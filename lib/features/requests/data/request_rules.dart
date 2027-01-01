import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';

/// Reason why a user cannot send an adoption/foster request for an animal.
enum RequestBlockReason {
  missingOwner,
  ownAnimal,
  adopted,
  deleted,
}

/// Checks whether [currentUserId] is allowed to send a request for [animal].
///
/// Returns `null` when allowed, otherwise the [RequestBlockReason].
RequestBlockReason? requestBlockReasonForAnimal(
  Animal animal, {
  required String? currentUserId,
}) {
  final ownerUid = animal.ownerId?.trim() ?? '';
  if (ownerUid.isEmpty) return RequestBlockReason.missingOwner;

  final myUid = currentUserId?.trim() ?? '';
  if (myUid.isNotEmpty && ownerUid == myUid) {
    return RequestBlockReason.ownAnimal;
  }

  if (animal.status == AnimalStatus.adopted) {
    return RequestBlockReason.adopted;
  }
  if (animal.status == AnimalStatus.deleted) {
    return RequestBlockReason.deleted;
  }

  return null;
}

/// Returns `true` when [currentUserId] may send a request for [animal].
bool canSendRequestForAnimal(
  Animal animal, {
  required String? currentUserId,
}) =>
    requestBlockReasonForAnimal(animal, currentUserId: currentUserId) == null;

/// Only a pending request can change, and only to a final status.
bool canChangeRequestStatus(String from, String to) =>
    from == 'pending' &&
    const ['accepted', 'declined', 'cancelled'].contains(to);
