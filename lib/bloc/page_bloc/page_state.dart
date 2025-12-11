

abstract class PageState {}

class PageInitial extends PageState {}

class PageLoading extends PageState {}

class PageError extends PageState {
  final String message;
  PageError(this.message);
}

class PageLoaded extends PageState {
  final List<dynamic> components;
  PageLoaded(this.components);
}
