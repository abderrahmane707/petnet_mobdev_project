class RequestItem {
  final String id;
  final String animalId;
  final String animalName;
  final String requesterName;
  final String type;
  final String status;
  final String message;
  final String direction;
  final String date;

  /// The animal owner's uid; null for local demo rows. Not part of [toMap].
  final String? ownerId;

  const RequestItem({
    required this.id,
    required this.animalId,
    required this.animalName,
    required this.requesterName,
    required this.type,
    required this.status,
    required this.message,
    required this.direction,
    required this.date,
    this.ownerId,
  });

  factory RequestItem.fromMap(Map<String, Object?> map) {
    return RequestItem(
      id: map['id'] as String,
      animalId: (map['animal_id'] as String?) ?? '',
      animalName: (map['animal_name'] as String?) ?? '',
      requesterName: (map['requester_name'] as String?) ?? '',
      type: (map['type'] as String?) ?? 'Adoption',
      status: (map['status'] as String?) ?? 'pending',
      message: (map['message'] as String?) ?? '',
      direction: (map['direction'] as String?) ?? 'received',
      date: (map['date'] as String?) ?? '',
      ownerId: map['owner_id'] as String?,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'animal_id': animalId,
      'animal_name': animalName,
      'requester_name': requesterName,
      'type': type,
      'status': status,
      'message': message,
      'direction': direction,
      'date': date,
    };
  }
}