import 'package:oneinsure/models/document_item.dart';

enum Relationship { father, mother, spouse, child, other }

extension RelationshipX on Relationship {
  String get label {
    switch (this) {
      case Relationship.father: return 'Father';
      case Relationship.mother: return 'Mother';
      case Relationship.spouse: return 'Spouse';
      case Relationship.child:  return 'Child';
      case Relationship.other:  return 'Other';
    }
  }

  String get emoji {
    switch (this) {
      case Relationship.father: return '👨';
      case Relationship.mother: return '👩';
      case Relationship.spouse: return '💑';
      case Relationship.child:  return '🧒';
      case Relationship.other:  return '👤';
    }
  }
}

class PolicyItem {
  final String name;
  final String provider;
  final String type;
  final String cover;
  final String renewsOn;

  const PolicyItem({
    required this.name,
    required this.provider,
    required this.type,
    required this.cover,
    required this.renewsOn,
  });
}

class FamilyMember {
  final String id;
  final String name;
  final Relationship relationship;
  final int? age;
  final bool isPrimary;
  final String? photoUrl;
  final bool kycDone;
  final List<PolicyItem> policies;
  final int claims;
  final List<DocumentItem> documents;

  const FamilyMember({
    required this.id,
    required this.name,
    required this.relationship,
    this.age,
    this.isPrimary = false,
    this.photoUrl,
    this.kycDone = false,
    this.policies = const [],
    this.claims = 0,
    this.documents = const [],
  });

  String get subtitle {
    if (isPrimary) return 'Primary · Account holder';
    if (age != null) return '${relationship.label} · $age yrs';
    return relationship.label;
  }
}

List<FamilyMember> demoFamily() {
  return [
    const FamilyMember(
      id: 'arjun',
      name: 'Arjun Sharma',
      relationship: Relationship.other,
      isPrimary: true,
      photoUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200',
    ),
    FamilyMember(
      id: 'priya',
      name: 'Priya Sharma',
      relationship: Relationship.spouse,
      age: 34,
      kycDone: true,
      claims: 0,
      photoUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200',
      policies: const [
        PolicyItem(name: 'Star Health Family Floater', provider: 'Star Health Insurance', type: 'Health', cover: '₹10 L', renewsOn: '15 Aug'),
        PolicyItem(name: 'HDFC Life Click 2 Protect', provider: 'HDFC Life Insurance', type: 'Term Life', cover: '₹1.0 Cr', renewsOn: '22 Mar'),
      ],
      documents: [
        DocumentItem(title: 'Aadhaar Card', isRequired: true, verified: true),
        DocumentItem(title: 'PAN Card', isRequired: true, verified: true),
      ],
    ),
    const FamilyMember(
      id: 'rohan',
      name: 'Rohan Sharma',
      relationship: Relationship.child,
      age: 8,
      photoUrl: 'https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?w=200',
    ),
    FamilyMember(
      id: 'meena',
      name: 'Meena Sharma',
      relationship: Relationship.mother,
      age: 62,
      kycDone: true,
      claims: 0,
      photoUrl: 'https://images.unsplash.com/photo-1554151228-14d9def656e4?w=200',
      policies: const [
        PolicyItem(name: 'Star Health Family Floater', provider: 'Star Health Insurance', type: 'Health', cover: '₹10 L', renewsOn: '15 Aug'),
        PolicyItem(name: 'HDFC Life Click 2 Protect', provider: 'HDFC Life Insurance', type: 'Term Life', cover: '₹1.0 Cr', renewsOn: '22 Mar'),
      ],
      documents: [
        DocumentItem(title: 'Aadhaar Card', isRequired: true, verified: true),
        DocumentItem(title: 'PAN Card', isRequired: true, verified: true),
      ],
    ),
  ];
}
