class TaskModel {
  final String title;
  final String description;
  final String status;
  final String? completedBy;
  final String? completedDate;

  TaskModel({
    required this.title,
    required this.description,
    required this.status,
    this.completedBy,
    this.completedDate,
  });

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      title: map['title'],
      description: map['description'],
      status: map['status'],
      completedBy: map['completedBy'],
      completedDate: map['completedDate'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'status': status,
      'completedBy': completedBy,
      'completedDate': completedDate,
    };
  }
}
