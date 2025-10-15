import 'package:equatable/equatable.dart';

abstract class PropertyListEvent extends Equatable {
  const PropertyListEvent();

  @override
  List<Object?> get props => [];
}

class LoadProperties extends PropertyListEvent {
  const LoadProperties();
}

class LoadMoreProperties extends PropertyListEvent {
  const LoadMoreProperties();
}

class GoToPage extends PropertyListEvent {
  final int page;
  const GoToPage(this.page);

  @override
  List<Object?> get props => [page];
}

class SearchProperties extends PropertyListEvent {
  final String query;

  const SearchProperties(this.query);

  @override
  List<Object?> get props => [query];
}

class ClearSearch extends PropertyListEvent {
  const ClearSearch();
}
