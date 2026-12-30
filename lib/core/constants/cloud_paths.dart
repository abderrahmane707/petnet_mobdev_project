/// Single source of truth for all Firestore collection and field names.
/// Agreed contract between Member A and Member B (Day 1, Section 4.1).
class CloudPaths {
  CloudPaths._();

  // ---- Collections ----
  static const String users = 'users';
  static const String privateSub = 'private';
  static const String privateAccountDoc = 'account';
  static const String savedSub = 'saved';
  static const String notificationsSub = 'notifications';

  static const String animals = 'animals';
  static const String animalPhotos = 'animal_photos';
  static const String requests = 'requests';
  static const String conversations = 'conversations';
  static const String messagesSub = 'messages';
  static const String subscriptions = 'subscriptions';
  static const String reports = 'reports';
  static const String organizations = 'organizations';

  // ---- User (public: users/{uid}) ----
  static const String name = 'name';
  static const String role = 'role'; // adopter | owner | shelter
  static const String wilaya = 'wilaya';
  static const String orgName = 'orgName';
  static const String about = 'about';
  static const String avatar = 'avatar'; // Blob (200 px)
  static const String contactPhone = 'contactPhone';
  static const String verified = 'verified';
  static const String createdAt = 'createdAt';
  static const String updatedAt = 'updatedAt';

  // ---- User (private: users/{uid}/private/account) ----
  static const String email = 'email';
  static const String phone = 'phone';
  static const String fcmToken = 'fcmToken';

  // ---- Animals (animals/{id}) ----
  static const String species = 'species';
  static const String breed = 'breed';
  static const String sex = 'sex';
  static const String size = 'size';
  static const String ageLabel = 'ageLabel';
  static const String status = 'status'; // available | pending | adopted | deleted
  static const String isUrgent = 'isUrgent';
  static const String condition = 'condition';
  static const String health = 'health';
  static const String temperament = 'temperament';
  static const String story = 'story';
  static const String ownerId = 'ownerId';
  static const String ownerName = 'ownerName';
  static const String shelterName = 'shelterName';
  static const String photoCount = 'photoCount';
  static const String thumb = 'thumb'; // Blob (~25 KB)
  static const String location = 'location';//i added this after your request

  // ---- Animal Photos (animal_photos/{animalId}_{n}) ----
  static const String animalId = 'animalId';
  static const String conversationId = 'conversationId';
  static const String index = 'index';
  static const String data = 'data'; // Blob (<= 150 KB)

  // ---- Requests (requests/{id}) ----
  static const String animalName = 'animalName';
  static const String requesterId = 'requesterId';
  static const String requesterName = 'requesterName';
  static const String type = 'type'; // Adoption | Foster
  static const String message = 'message';
  // status: pending | accepted | declined | cancelled

  // ---- Conversations & Messages ----
  static const String participants = 'participants';
  static const String names = 'names';
  static const String lastMessage = 'lastMessage';
  static const String lastAt = 'lastAt';
  static const String unread = 'unread';
  static const String senderId = 'senderId';
  static const String text = 'text';

  // ---- Saved (users/{uid}/saved/{animalId}) ----
  static const String savedAt = 'savedAt';

  // ---- Notifications (users/{uid}/notifications/{nid}) ----
  static const String kind = 'kind'; // request | answer | message | listing | adopted | plan
  static const String title = 'title';
  static const String body = 'body';
  static const String read = 'read';

  // ---- Subscriptions (subscriptions/{id}) ----
  static const String uid = 'uid';
  static const String plan = 'plan';
  static const String method = 'method';
  static const String reference = 'reference';
  static const String receipt = 'receipt'; // Blob (optional, <= 200 KB)
  static const String planUntil = 'planUntil';
  // status: pending | active | rejected

  // ---- Reports (reports/{id}) ----
  static const String reporterId = 'reporterId';
  static const String reason = 'reason';
  static const String details = 'details';

  // ---- Organizations (organizations/{id}) ----
  // type: vet | pet_store
}
