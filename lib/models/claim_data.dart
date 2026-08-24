import 'document_item.dart';

/// Simple in-memory model that accumulates answers as the user
/// moves through the "Raise a New Claim" flow. Passed forward
/// screen-to-screen via constructors.
class ClaimData {
  // Policy
  String? policyIcon; // emoji shown in the little avatar box
  String? policyName;
  String? policyProvider;
  String? policyCategory; // Health / Term Life / Car / Two-Wheeler ...

  // Claim type
  String? claimType; // Health, Motor, Life & Term, Travel

  // Health
  String? claimMode; // Cashless / Reimbursement
  String? hospitalName;
  DateTime? admissionDate;
  String? hospReason; // Accident / Planned Surgery / Sudden Illness / Maternity / Other

  // Motor
  String? motorIncidentType; // Accident / Own Damage, Third-Party Damage, Theft
  bool? firFiled;

  // Life & Term
  String? relationship; // Nominee / Legal Heir / Other
  String? policyholderName;
  DateTime? dateOfPassing;

  // Travel
  String? travelClaimType; // Trip Cancellation / Delay, Medical Emergency Abroad, Baggage Loss / Delay
  String? tripDates;
  String? travelDescription;

  // Documents (populated once we know the claim type)
  List<DocumentItem> documents = [];

  int get uploadedCount => documents.where((d) => d.isUploaded).length;
  int get totalCount => documents.length;
  int get missingRequiredCount =>
      documents.where((d) => d.isRequired && !d.isUploaded).length;
}
