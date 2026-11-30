// lib/data/mock_data.dart

class MockUser {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String wilaya;
  final String role;
  final String avatar;

  const MockUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.wilaya,
    required this.role,
    required this.avatar,
  });
}

class MockShelter {
  final String id;
  final String name;
  final String location;
  final String phone;
  final String description;
  final int animalsCount;

  const MockShelter({
    required this.id,
    required this.name,
    required this.location,
    required this.phone,
    required this.description,
    required this.animalsCount,
  });
}

class MockRequest {
  final String id;
  final String animalName;
  final String requesterName;
  final String type;
  final String status;
  final String date;
  final String message;

  const MockRequest({
    required this.id,
    required this.animalName,
    required this.requesterName,
    required this.type,
    required this.status,
    required this.date,
    this.message = '',
  });
}

class MockConversation {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final bool unread;

  const MockConversation({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    this.unread = false,
  });
}

// USERS

const kMockUsers = [
  MockUser(
    id: 'u1',
    name: 'Rami',
    email: 'rami@example.com',
    phone: '0550000001',
    wilaya: 'Algiers',
    role: 'Adopter',
    avatar: 'assets/images/rami.png',
  ),
  MockUser(
    id: 'u2',
    name: 'Sara',
    email: 'sara@example.com',
    phone: '0550000002',
    wilaya: 'Oran',
    role: 'Owner',
    avatar: 'assets/images/profile.png',
  ),
];

// SHELTERS

const kMockShelters = [
  MockShelter(
    id: 's1',
    name: 'Refuge El Rifq',
    location: 'Algiers',
    phone: '0551000001',
    description: 'A shelter dedicated to helping animals find loving homes.',
    animalsCount: 12,
  ),
  MockShelter(
    id: 's2',
    name: 'Hope Animals',
    location: 'Oran',
    phone: '0551000002',
    description: 'Rescue and adoption community.',
    animalsCount: 8,
  ),
  MockShelter(
    id: 's3',
    name: 'Pet Care Association',
    location: 'Blida',
    phone: '0551000003',
    description: 'Helping abandoned animals.',
    animalsCount: 6,
  ),
];

// REQUESTS

const kMockRequests = [
  MockRequest(
    id: 'r1',
    animalName: 'Rami',
    requesterName: 'Amine',
    type: 'Adoption',
    status: 'Pending',
    date: 'Today',
    message: '"I have a quiet home and lots of time to help them settle in..."',
  ),
  MockRequest(
    id: 'r2',
    animalName: 'Mina',
    requesterName: 'Lina',
    type: 'Foster',
    status: 'Accepted',
    date: 'Yesterday',
    message: '"I have a garden and I work from home, they would never be alone."',
  ),
  MockRequest(
    id: 'r3',
    animalName: 'Nougat',
    requesterName: 'Yasmine',
    type: 'Adoption',
    status: 'Pending',
    date: '2 days ago',
    message: '"My children would love to give them a warm home."',
  ),
];

// CONVERSATIONS

const kMockConversations = [
  MockConversation(
    id: 'c1',
    name: 'Refuge El Rifq',
    lastMessage: 'Thank you for your interest!',
    time: '10:30',
    unread: true,
  ),
  MockConversation(
    id: 'c2',
    name: 'Amine',
    lastMessage: 'Is the puppy still available?',
    time: 'Yesterday',
  ),
  MockConversation(
    id: 'c3',
    name: 'Sara',
    lastMessage: 'I will send you more photos.',
    time: 'Monday',
  ),
];

/// 'adopter' | 'owner' | 'shelter'  (MVP: in-memory, no backend)
String selectedUserRole = 'adopter';

int ownerPostedCount = 4;       // demo: the next post hits the limit
const int ownerLimit = 5;
bool shelterHasPlus = false;   // set to true by the Subscription request page

/// Requests shown on the Dashboard and on Incoming requests (Received tab).
/// Accept / Decline remove items from this list (in memory only).
final List<MockRequest> receivedRequests = List.of(kMockRequests);

/// Requests I sent (Incoming requests, Sent tab).
const kSentRequests = [
  MockRequest(
    id: 's1',
    animalName: 'Felfel',
    requesterName: 'Refuge El Rifq',
    type: 'Adoption',
    status: 'Pending',
    date: 'Today',
  ),
  MockRequest(
    id: 's2',
    animalName: 'Mina',
    requesterName: 'Refuge El Rifq',
    type: 'Foster',
    status: 'Accepted',
    date: 'Yesterday',
  ),
];

/// Organizations shown on the Community directory (page 10).
class MockOrg {
  final String initials;
  final String name;
  final String location;
  final double distanceKm;
  final String type; // 'Shelter' | 'Vet' | 'Pet store'

  const MockOrg({
    required this.initials,
    required this.name,
    required this.location,
    required this.distanceKm,
    required this.type,
  });
}

const kMockOrgs = [
  MockOrg(
      initials: 'ER',
      name: 'El Rifq Shelter',
      location: 'Alger',
      distanceKm: 2.4,
      type: 'Shelter'),
  MockOrg(
      initials: 'AP',
      name: "Association Paw's",
      location: 'Blida',
      distanceKm: 18,
      type: 'Shelter'),
  MockOrg(
      initials: 'HA',
      name: 'Hope Animals',
      location: 'Oran',
      distanceKm: 6,
      type: 'Shelter'),
  MockOrg(
      initials: 'DA',
      name: 'Cabinet Dr. Amel',
      location: 'Alger Centre',
      distanceKm: 4,
      type: 'Vet'),
  MockOrg(
      initials: 'VB',
      name: 'Clinique V\u00e9to Bab Ezzouar',
      location: 'Alger',
      distanceKm: 9,
      type: 'Vet'),
  MockOrg(
      initials: 'AM',
      name: 'Animalerie Mon Ami',
      location: 'Alger',
      distanceKm: 3.5,
      type: 'Pet store'),
];