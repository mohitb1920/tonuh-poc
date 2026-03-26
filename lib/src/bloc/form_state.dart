import 'package:equatable/equatable.dart';
import 'package:tanuh_poc/src/data/models/form_entry.dart';

class FormState extends Equatable {
  const FormState({
    this.entries = const [],
    this.isLoading = false,
    this.isSyncing = false,
    this.message,
  });

  final List<FormEntry> entries;
  final bool isLoading;
  final bool isSyncing;
  final String? message;

  FormState copyWith({
    List<FormEntry>? entries,
    bool? isLoading,
    bool? isSyncing,
    String? message,
  }) {
    return FormState(
      entries: entries ?? this.entries,
      isLoading: isLoading ?? this.isLoading,
      isSyncing: isSyncing ?? this.isSyncing,
      message: message,
    );
  }

  @override
  List<Object?> get props => [entries, isLoading, isSyncing, message];
}
