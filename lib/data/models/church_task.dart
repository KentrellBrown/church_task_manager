import 'package:equatable/equatable.dart';

class ChurchTask extends Equatable {
  const ChurchTask({
    required this.id,
    required this.name,
    this.description,
    this.isCompleted = false,
    this.completedBy,
    this.completedAt,
  });

  final String id;
  final String name;
  final String? description;
  final bool isCompleted;
  final String? completedBy;
  final DateTime? completedAt;

  ChurchTask copyWith({
    String? id,
    String? name,
    String? description,
    bool? isCompleted,
    String? completedBy,
    DateTime? completedAt,
  }) {
    return ChurchTask(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      completedBy: completedBy ?? this.completedBy,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        isCompleted,
        completedBy,
        completedAt,
      ];
}
