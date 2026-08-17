import 'package:flutter/material.dart';
import '../models/advisor.dart';

final List<Advisor> mockAdvisors = [
  const Advisor(
    name: 'Rahul Mehta',
    role: 'CERTIFIED FINANCIAL PLANNER',
    avatarColor: Color(0xFF64748B),
    rating: 4.9,
    reviews: 312,
    years: 11,
    languages: ['English', 'Hindi', 'Gujarati'],
    online: true,
  ),
  const Advisor(
    name: 'Kavitha Nair',
    role: 'INSURANCE ADVISOR',
    avatarColor: Color(0xFFDB6B8F),
    rating: 4.8,
    reviews: 245,
    years: 8,
    languages: ['English', 'Malayalam', 'Tamil'],
    online: true,
  ),
  const Advisor(
    name: 'Vikram Singh',
    role: 'SENIOR INSURANCE CONSULTANT',
    avatarColor: Color(0xFF4B6CB7),
    rating: 4.7,
    reviews: 189,
    years: 15,
    languages: ['English', 'Hindi', 'Punjabi'],
    online: false,
    bookOnly: true,
  ),
  const Advisor(
    name: 'Ananya Krishnan',
    role: 'CERTIFIED INSURANCE PLANNER',
    avatarColor: Color(0xFF7C6FDB),
    rating: 4.9,
    reviews: 423,
    years: 12,
    languages: ['English', 'Kannada', 'Tamil'],
    online: true,
  ),
];
