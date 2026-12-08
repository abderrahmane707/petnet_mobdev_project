import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/dummy_animals.dart';
import 'package:petnet_mobdev_project/core/database/mock_data.dart';

class ChatBubbleData {
  final String text;
  final bool isMe;
  final String? receipt;

  const ChatBubbleData({
    required this.text,
    required this.isMe,
    this.receipt,
  });
}

class ConversationThread {
  final String id;
  final String name;
  final String lastMessage;
  final String time;
  final bool unread;
  final String avatar;
  final Animal animal;
  final String statusLabel;
  final List<ChatBubbleData> messages;

  const ConversationThread({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unread,
    required this.avatar,
    required this.animal,
    required this.statusLabel,
    required this.messages,
  });
}

enum NotificationKind { request, message, listing, adopted }

class AppNotification {
  final String id;
  final String title;
  final String subtitle;
  final String time;
  final NotificationKind kind;
  final bool isToday;
  final bool unread;
  final String? animalId;

  const AppNotification({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.kind,
    required this.isToday,
    this.unread = false,
    this.animalId,
  });
}

const List<ChatBubbleData> _defaultShelterMessages = [
  ChatBubbleData(
    text: 'Salam Sara! Thank you for your kind request for Rami.',
    isMe: false,
  ),
  ChatBubbleData(
    text:
        "Salam! I'm so happy to hear from you. He sounds perfect for our family.",
    isMe: true,
  ),
  ChatBubbleData(
    text: 'Would you be available to meet him this Saturday morning?',
    isMe: false,
  ),
  ChatBubbleData(
    text: 'Yes, 10:30 would be lovely.',
    isMe: true,
    receipt: 'Read 10:14',
  ),
];

/// Reuses teammate's [kMockConversations] read-only and enriches each entry
/// with an avatar, linked [Animal], and static sample bubbles for Chat.
List<ConversationThread> get kConversationThreads => kMockConversations.map((c) {
      switch (c.id) {
        case 'c1':
          return ConversationThread(
            id: c.id,
            name: c.name,
            lastMessage: c.lastMessage,
            time: c.time,
            unread: c.unread,
            avatar: 'assets/images/rami.png',
            animal: findAnimal('rami'),
            statusLabel: 'Adoption request · Pending',
            messages: _defaultShelterMessages,
          );
        case 'c2':
          return ConversationThread(
            id: c.id,
            name: c.name,
            lastMessage: c.lastMessage,
            time: c.time,
            unread: c.unread,
            avatar: 'assets/images/felfel.png',
            animal: findAnimal('felfel'),
            statusLabel: 'Adoption request · Pending',
            messages: const [
              ChatBubbleData(
                text: 'Salam! Is Felfel still available for adoption?',
                isMe: false,
              ),
              ChatBubbleData(
                text: 'Yes, he is! Would you like to visit him this week?',
                isMe: true,
                receipt: 'Read Yesterday',
              ),
            ],
          );
        default:
          return ConversationThread(
            id: c.id,
            name: c.name,
            lastMessage: c.lastMessage,
            time: c.time,
            unread: c.unread,
            avatar: 'assets/images/mina.png',
            animal: findAnimal('mina'),
            statusLabel: 'Foster request · Accepted',
            messages: const [
              ChatBubbleData(
                text: 'Thank you for your interest in Mina.',
                isMe: false,
              ),
              ChatBubbleData(
                text: 'I will send you more photos.',
                isMe: false,
              ),
            ],
          );
      }
    }).toList();

ConversationThread threadForRecipient(String name, {Animal? animal}) {
  final target = name.trim().toLowerCase();
  for (final t in kConversationThreads) {
    if (t.name.toLowerCase() == target) return t;
  }
  final resolvedAnimal = animal ?? kAnimals.first;
  return ConversationThread(
    id: 'thread_$target',
    name: name,
    lastMessage: 'Thank you for reaching out!',
    time: 'Today',
    unread: false,
    avatar: resolvedAnimal.image,
    animal: resolvedAnimal,
    statusLabel: 'Adoption inquiry · Active',
    messages: [
      ChatBubbleData(
        text: 'Salam! Welcome to $name. How can we help you today?',
        isMe: false,
      ),
      ChatBubbleData(
        text: "Hi! I'd love to learn more about your animals.",
        isMe: true,
        receipt: 'Read Now',
      ),
    ],
  );
}

const List<AppNotification> kAppNotifications = [
  AppNotification(
    id: 'n1',
    title: 'A new request for Rami',
    subtitle: 'Sara B. sent an adoption request.',
    time: '5 min',
    kind: NotificationKind.request,
    isToday: true,
    unread: true,
    animalId: 'rami',
  ),
  AppNotification(
    id: 'n2',
    title: 'New message from El Rifq',
    subtitle: 'Rami would be happy to meet you!',
    time: '1h',
    kind: NotificationKind.message,
    isToday: true,
    unread: true,
    animalId: 'rami',
  ),
  AppNotification(
    id: 'n3',
    title: 'Your listing is live',
    subtitle: 'Mina is now visible to the community.',
    time: '3h',
    kind: NotificationKind.listing,
    isToday: true,
    animalId: 'mina',
  ),
  AppNotification(
    id: 'n4',
    title: 'A happy ending',
    subtitle: 'Felfel was marked as adopted.',
    time: '2d',
    kind: NotificationKind.adopted,
    isToday: false,
    animalId: 'felfel',
  ),
];
