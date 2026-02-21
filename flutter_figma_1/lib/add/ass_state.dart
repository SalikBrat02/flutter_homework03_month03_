class AddState {
  final bool isSaved;
  final bool showError;

  const AddState({
    required this.isSaved,
    required this.showError,
  });

  factory AddState.initial() =>
      const AddState(isSaved: false, showError: false);

  AddState copyWith({bool? isSaved, bool? showError}) {
    return AddState(
      isSaved: isSaved ?? this.isSaved,
      showError: showError ?? this.showError,
    );
  }
}