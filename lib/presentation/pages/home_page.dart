import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/property_list/property_list_bloc.dart';
import '../bloc/property_list/property_list_event.dart';
import '../bloc/property_list/property_list_state.dart';
import '../widgets/property_card.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/loading_widget.dart';
import 'property_detail_page.dart';
import 'explore_page.dart';
import '../bloc/settings/settings_cubit.dart';
import '../bloc/settings/settings_state.dart';
import '../../l10n/app_localizations.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<PropertyListBloc>().add(const LoadProperties());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }


  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      context.read<PropertyListBloc>().add(const ClearSearch());
    } else {
      context.read<PropertyListBloc>().add(SearchProperties(query));
    }
  }

  void _onClearSearch() {
    _searchController.clear();
    context.read<PropertyListBloc>().add(const ClearSearch());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).properties,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        actions: [
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                PageRouteBuilder(
                  transitionDuration: const Duration(milliseconds: 350),
                  pageBuilder: (_, animation, _) => FadeTransition(
                    opacity: animation,
                    child: const ExplorePage(),
                  ),
                ),
              );
            },
            label: Text(AppLocalizations.of(context).explore),
            icon: const Icon(Icons.image),
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      body: Column(
        children: [
          SearchBarWidget(
            initialValue: _searchController.text,
            onChanged: _onSearchChanged,
            onClear: _onClearSearch,
          ),
          Expanded(
            child: BlocBuilder<PropertyListBloc, PropertyListState>(
              builder: (context, state) {
                if (state.status == PropertyListStatus.initial ||
                    state.status == PropertyListStatus.loading) {
                  return const LoadingWidget();
                }

                if (state.status == PropertyListStatus.failure) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '${AppLocalizations.of(context).errorPrefix} ${state.errorMessage}',
                          style: const TextStyle(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            context.read<PropertyListBloc>().add(
                              const LoadProperties(),
                            );
                          },
                          child: Text(AppLocalizations.of(context).retry),
                        ),
                      ],
                    ),
                  );
                }

                if (state.properties.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppLocalizations.of(context).listEmpty,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<PropertyListBloc>().add(
                      const LoadProperties(),
                    );
                  },
                  child: Column(
                    children: [
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 150),
                          child: ListView.builder(
                            key: ValueKey(
                              'page-${state.currentPage}-${state.searchQuery ?? ''}',
                            ),
                            itemCount: state.properties.length,
                            itemBuilder: (context, index) {
                              final property = state.properties[index];
                              return TweenAnimationBuilder<double>(
                                duration: const Duration(milliseconds: 250),
                                tween: Tween(begin: 0.9, end: 1.0),
                                builder: (context, scale, child) {
                                  return Transform.scale(
                                    scale: scale,
                                    child: child,
                                  );
                                },
                                child: PropertyCard(
                                  property: property,
                                  onTap: () {
                                    Navigator.of(context).push(
                                      PageRouteBuilder(
                                        transitionsBuilder:
                                            (
                                              context,
                                              animation,
                                              secondaryAnimation,
                                              child,
                                            ) => SlideTransition(
                                              position: Tween<Offset>(
                                                begin: const Offset(0, 1),
                                                end: Offset.zero,
                                              ).animate(animation),
                                              child: child,
                                            ),
                                        transitionDuration: const Duration(
                                          milliseconds: 450,
                                        ),
                                        pageBuilder: (_, animation, _) =>
                                            FadeTransition(
                                              opacity: animation,
                                              child: PropertyDetailPage(
                                                propertyId: property.id,
                                              ),
                                            ),
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      _PaginationBar(
                        total: state.totalCount,
                        page: state.currentPage,
                        pageSize: 10,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                AppLocalizations.of(context).settings,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const Divider(height: 1),
            BlocBuilder<SettingsCubit, SettingsState>(
              builder: (context, state) {
                return SwitchListTile(
                  title: Text(AppLocalizations.of(context).darkMode),
                  value: state.themeMode == ThemeMode.dark,
                  onChanged: (value) => context
                      .read<SettingsCubit>()
                      .setThemeMode(value ? ThemeMode.dark : ThemeMode.light),
                );
              },
            ),
            ListTile(
              title: Text(AppLocalizations.of(context).language),
              trailing: BlocBuilder<SettingsCubit, SettingsState>(
                builder: (context, state) {
                  return DropdownButton<Locale>(
                    value: state.locale,
                    items: [
                      DropdownMenuItem(
                        value: const Locale('en'),
                        child: Text(AppLocalizations.of(context).english),
                      ),
                      DropdownMenuItem(
                        value: const Locale('es'),
                        child: Text(AppLocalizations.of(context).spanish),
                      ),
                    ],
                    onChanged: (loc) {
                      if (loc != null) {
                        context.read<SettingsCubit>().setLocale(loc);
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaginationBar extends StatelessWidget {
  final int total;
  final int page;
  final int pageSize;

  const _PaginationBar({
    required this.total,
    required this.page,
    required this.pageSize,
  });

  @override
  Widget build(BuildContext context) {
    final totalPages = (total / pageSize).ceil();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Text('${AppLocalizations.of(context).total}: $total'),
          const SizedBox(width: 8),
          Text('${AppLocalizations.of(context).page} $page / $totalPages'),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: page > 1
                ? () => context.read<PropertyListBloc>().add(GoToPage(page - 1))
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: page < totalPages
                ? () => context.read<PropertyListBloc>().add(GoToPage(page + 1))
                : null,
          ),
        ],
      ),
    );
  }
}
