import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:mini_app/l10n/app_localizations.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  static const int _batchSize = 30;
  final ScrollController _scrollController = ScrollController();
  final List<int> _ids = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadMore();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      _loadMore();
    }
  }

  void _loadMore() {
    if (_isLoading) return;
    setState(() => _isLoading = true);
    final start = _ids.isEmpty ? 1 : _ids.last + 1;
    final newIds = List<int>.generate(_batchSize, (i) => start + i);
    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() {
        _ids.addAll(newIds);
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width >= 1200
        ? 6
        : width >= 900
        ? 5
        : width >= 700
        ? 4
        : width >= 500
        ? 3
        : 2;

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).explore)),
      body: NotificationListener<OverscrollIndicatorNotification>(
        onNotification: (n) {
          n.disallowIndicator();
          return false;
        },
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(8),
              sliver: SliverMasonryGrid.count(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childCount: _ids.length,
                itemBuilder: (context, index) {
                  final id = _ids[index];
                  final rand = Random(id);
                  final w = 200 + rand.nextInt(200);
                  final h = 200 + rand.nextInt(300);
                  final url = 'https://picsum.photos/id/$id/$w/$h';
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      final tileWidth = constraints.maxWidth;
                      final aspectRatio = h / w;
                      final tileHeight = max(120.0, tileWidth * aspectRatio);

                      return SizedBox(
                        height: tileHeight,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              CachedNetworkImage(
                                imageUrl: url,
                                fit: BoxFit.cover,
                                placeholder: (context, _) =>
                                    Container(color: Colors.grey[300]),
                                errorWidget: (context, _, _) => Container(
                                  color: Colors.grey[200],
                                  alignment: Alignment.center,
                                  child: const Icon(Icons.broken_image),
                                ),
                              ),
                              Positioned(
                                right: 8,
                                bottom: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '#$id  ${w}x$h',
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            SliverToBoxAdapter(
              child: Visibility(
                visible: _isLoading,
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
