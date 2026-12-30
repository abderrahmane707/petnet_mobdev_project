import 'package:petnet_mobdev_project/core/database/mock_data.dart';

enum OrganizationKind { shelter, vet, petStore }

class Organization {
  final String id;
  final String name;
  final String initials;
  final String location;
  final String subtitle;
  final String phone;
  final String hours;
  final String description;
  final int animalsCount;
  final OrganizationKind kind;
  final bool isVerified;
  final String? ownerUid;

  const Organization({
    required this.id,
    required this.name,
    required this.initials,
    required this.location,
    required this.subtitle,
    required this.phone,
    required this.hours,
    required this.description,
    this.animalsCount = 0,
    this.kind = OrganizationKind.shelter,
    this.isVerified = true,
    this.ownerUid,
  });

  bool get hasAccount => ownerUid != null && ownerUid!.trim().isNotEmpty;

  factory Organization.fromMap(Map<String, Object?> map) {
    final name = ((map['name'] as String?) ?? '').trim();
    final wilaya = ((map['wilaya'] as String?) ?? '').trim();
    final phone = ((map['phone'] as String?) ?? '').trim();
    final rawOwnerUid = ((map['owner_uid'] as String?) ?? '').trim();
    final rawType = ((map['type'] as String?) ?? '').trim().toLowerCase();
    final kind = switch (rawType) {
      'vet' => OrganizationKind.vet,
      'pet_store' || 'pet store' => OrganizationKind.petStore,
      _ => OrganizationKind.shelter,
    };

    return Organization(
      id: (map['id'] as String?) ?? '',
      name: name,
      initials: _initialsFor(name),
      location: wilaya,
      subtitle: wilaya,
      phone: phone,
      hours: '',
      description: '',
      kind: kind,
      isVerified: ((map['verified'] as num?)?.toInt() ?? 0) == 1,
      ownerUid: rawOwnerUid.isEmpty ? null : rawOwnerUid,
    );
  }
}

String _initialsFor(String name) {
  final words = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();
  if (words.isEmpty) return 'PN';
  if (words.length == 1) {
    return words.first
        .substring(0, words.first.length >= 2 ? 2 : 1)
        .toUpperCase();
  }
  return '${words[0][0]}${words[1][0]}'.toUpperCase();
}

const Map<String, ({String hours, String? locationOverride, String? descriptionOverride})>
    _shelterExtras = {
  'Refuge El Rifq': (
    hours: '09:00-17:00',
    locationOverride: 'El Biar, Alger',
    descriptionOverride:
        'A small volunteer-led refuge giving abandoned animals medical care, safety and a loving path home since 2018.',
  ),
  'Hope Animals': (
    hours: '09:30-18:00',
    locationOverride: null,
    descriptionOverride: null,
  ),
  'Pet Care Association': (
    hours: '08:30-16:30',
    locationOverride: null,
    descriptionOverride: null,
  ),
};

/// Reuses teammate's [kMockShelters] read-only and fills in missing display
/// fields like opening [hours] and [initials].
List<Organization> get kShelterOrganizations => kMockShelters.map((s) {
      final extra = _shelterExtras[s.name];
      final loc = extra?.locationOverride ?? s.location;
      return Organization(
        id: s.id,
        name: s.name,
        initials: s.name == 'Refuge El Rifq' ? 'ER' : _initialsFor(s.name),
        location: loc,
        subtitle: '$loc · ${s.animalsCount} animals',
        phone: s.phone,
        hours: extra?.hours ?? '09:00-17:00',
        description: extra?.descriptionOverride ?? s.description,
        animalsCount: s.animalsCount,
        kind: OrganizationKind.shelter,
      );
    }).toList();

const List<Organization> kExtraOrganizations = [
  Organization(
    id: 's_paws_oran',
    name: 'Paws of Oran',
    initials: 'PO',
    location: 'Oran',
    subtitle: 'Oran · 6 animals',
    phone: '0554 12 34 56',
    hours: '09:00-17:30',
    description:
        'A community rescue network in Oran caring for abandoned cats and dogs until they find safe homes.',
    animalsCount: 6,
    kind: OrganizationKind.shelter,
  ),
  Organization(
    id: 'v1',
    name: 'Cabinet Dr. Amel',
    initials: 'DA',
    location: 'Alger Centre',
    subtitle: 'Alger Centre · 4 km',
    phone: '0552000001',
    hours: '08:30-18:00',
    description:
        'Veterinary clinic providing vaccinations, emergency care, and preventive check-ups for companion animals.',
    kind: OrganizationKind.vet,
  ),
  Organization(
    id: 'v2',
    name: 'Clinique Vétérinaire El Biar',
    initials: 'CV',
    location: 'El Biar, Alger',
    subtitle: 'El Biar · 2.8 km',
    phone: '0552000002',
    hours: '09:00-19:00',
    description:
        'Full-service veterinary clinic supporting local shelters with sterilization, surgery, and follow-up care.',
    kind: OrganizationKind.vet,
  ),
  Organization(
    id: 'p1',
    name: 'PetShop Hydra',
    initials: 'PH',
    location: 'Hydra, Alger',
    subtitle: 'Hydra, Alger · 5 km',
    phone: '0553000001',
    hours: '09:30-20:00',
    description:
        'Trusted neighborhood pet store offering nutrition, accessories, and adoption starter kits.',
    kind: OrganizationKind.petStore,
  ),
  Organization(
    id: 'p2',
    name: 'Animalia Oran',
    initials: 'AO',
    location: 'Oran',
    subtitle: 'Oran · 7 km',
    phone: '0553000002',
    hours: '10:00-20:00',
    description:
        'Pet supply shop partnering with local rescues for food drives and adoption awareness.',
    kind: OrganizationKind.petStore,
  ),
];

List<Organization> get kAllOrganizations => [
      ...kShelterOrganizations,
      ...kExtraOrganizations,
    ];

/// Looks up an [Organization] by shelter name, falling back to a sensible
/// shelter profile if the name is not in the directory yet.
Organization organizationForShelterName(
  String shelterName, {
  String fallbackLocation = 'Algiers',
}) {
  final target = shelterName.trim().toLowerCase();
  for (final org in kAllOrganizations) {
    if (org.name.toLowerCase() == target) return org;
  }
  return Organization(
    id: 'org_$target',
    name: shelterName,
    initials: _initialsFor(shelterName),
    location: fallbackLocation,
    subtitle: fallbackLocation,
    phone: '0550 00 00 00',
    hours: '09:00-17:00',
    description:
        '$shelterName cares for rescued animals and helps them find safe, loving families.',
    animalsCount: 1,
    kind: OrganizationKind.shelter,
  );
}
