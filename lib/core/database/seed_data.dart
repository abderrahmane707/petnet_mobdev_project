const List<Map<String, Object?>> kSeedUsers = [
  {
    'id': 'u_demo',
    'name': 'Mina',
    'email': 'adopter@petnet.dz',
    'phone': '0550000001',
    'wilaya': 'Alger',
    'role': 'adopter',
    'org_name': '',
    'about': '',
    'avatar': 'assets/images/profile.png',
  },
];

// Animals come from Firestore now, so nothing is seeded locally.
const List<Map<String, Object?>> kSeedAnimals = [];

const List<Map<String, Object?>> kSeedSavedAnimals = [];

const List<Map<String, Object?>> kSeedRequests = [
  {
    'id': 'r1',
    'animal_id': 'rami',
    'animal_name': 'Rami',
    'requester_name': 'Amine',
    'type': 'Adoption',
    'status': 'pending',
    'message':
        '"I have a quiet home and lots of time to help them settle in..."',
    'direction': 'received',
    'date': 'Today',
  },
  {
    'id': 'r2',
    'animal_id': 'mina',
    'animal_name': 'Mina',
    'requester_name': 'Lina',
    'type': 'Foster',
    'status': 'pending',
    'message':
        '"I have a garden and I work from home, they would never be alone."',
    'direction': 'received',
    'date': 'Yesterday',
  },
  {
    'id': 'r3',
    'animal_id': 'nougat',
    'animal_name': 'Nougat',
    'requester_name': 'Yasmine',
    'type': 'Adoption',
    'status': 'pending',
    'message': '"My children would love to give them a warm home."',
    'direction': 'received',
    'date': '2 days ago',
  },
  {
    'id': 's1',
    'animal_id': 'felfel',
    'animal_name': 'Felfel',
    'requester_name': 'Refuge El Rifq',
    'type': 'Adoption',
    'status': 'pending',
    'message': '',
    'direction': 'sent',
    'date': 'Today',
  },
  {
    'id': 's2',
    'animal_id': 'mina',
    'animal_name': 'Mina',
    'requester_name': 'Refuge El Rifq',
    'type': 'Foster',
    'status': 'accepted',
    'message': '',
    'direction': 'sent',
    'date': 'Yesterday',
  },
];

const List<Map<String, Object?>> kSeedConversations = [
  {
    'id': 'c1',
    'name': 'Refuge El Rifq',
    'avatar': 'assets/images/rami.png',
    'last_message': 'Yes, 10:30 would be lovely.',
    'time': '10:30',
    'unread': 1,
  },
  {
    'id': 'c2',
    'name': 'Amine',
    'avatar': 'assets/images/profile.png',
    'last_message': 'Of course, any time after 10:00.',
    'time': 'Yesterday',
    'unread': 0,
  },
  {
    'id': 'c3',
    'name': 'Sara',
    'avatar': 'assets/images/profile.png',
    'last_message': 'I will send you more photos.',
    'time': 'Monday',
    'unread': 0,
  },
];

const List<Map<String, Object?>> kSeedMessages = [
  {
    'conversation_id': 'c1',
    'text': 'Salam Sara! Thank you for your kind request for Rami.',
    'is_mine': 0,
    'time': '10:05',
  },
  {
    'conversation_id': 'c1',
    'text': "Salam! I'm so happy to hear from you. He sounds perfect for our family.",
    'is_mine': 1,
    'time': '10:07',
  },
  {
    'conversation_id': 'c1',
    'text': 'Would you be available to meet him this Saturday morning?',
    'is_mine': 0,
    'time': '10:12',
  },
  {
    'conversation_id': 'c1',
    'text': 'Yes, 10:30 would be lovely.',
    'is_mine': 1,
    'time': '10:14',
  },
  {
    'conversation_id': 'c2',
    'text': 'Is the puppy still available?',
    'is_mine': 0,
    'time': '18:20',
  },
  {
    'conversation_id': 'c2',
    'text': 'Yes! Rami is still waiting for a loving family.',
    'is_mine': 1,
    'time': '18:22',
  },
  {
    'conversation_id': 'c2',
    'text': 'Great, can I come and meet him tomorrow?',
    'is_mine': 0,
    'time': '18:25',
  },
  {
    'conversation_id': 'c2',
    'text': 'Of course, any time after 10:00.',
    'is_mine': 1,
    'time': '18:27',
  },
  {
    'conversation_id': 'c3',
    'text': 'Hi Sara, could you share more photos of Mina?',
    'is_mine': 1,
    'time': '09:40',
  },
  {
    'conversation_id': 'c3',
    'text': 'Of course, give me a minute.',
    'is_mine': 0,
    'time': '09:42',
  },
  {
    'conversation_id': 'c3',
    'text': 'I will send you more photos.',
    'is_mine': 0,
    'time': '09:43',
  },
];

const List<Map<String, Object?>> kSeedNotifications = [
  {
    'id': 'n1',
    'kind': 'request',
    'title': 'A new request for Rami',
    'subtitle': 'Sara B. sent an adoption request.',
    'time': '6 min',
    'unread': 1,
    'animal_id': 'rami',
    'is_today': 1,
  },
  {
    'id': 'n2',
    'kind': 'message',
    'title': 'New message from El Rifq',
    'subtitle': 'Rami would be happy to meet you!',
    'time': '1h',
    'unread': 1,
    'animal_id': null,
    'is_today': 1,
  },
  {
    'id': 'n3',
    'kind': 'listing',
    'title': 'Your listing is live',
    'subtitle': 'Mina is now visible to the community.',
    'time': '2h',
    'unread': 0,
    'animal_id': 'mina',
    'is_today': 1,
  },
  {
    'id': 'n4',
    'kind': 'adopted',
    'title': 'A happy ending',
    'subtitle': 'Felfel was marked as adopted.',
    'time': '2d',
    'unread': 0,
    'animal_id': 'felfel',
    'is_today': 0,
  },
];

const List<Map<String, Object?>> kSeedSettings = [
  {'key': 'language', 'value': 'en'},
  {'key': 'push', 'value': 'true'},
  {'key': 'previews', 'value': 'true'},
  {'key': 'has_plus', 'value': 'false'},
  {'key': 'current_user_id', 'value': 'u_demo'},
];
