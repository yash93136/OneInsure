import 'package:oneinsure/screens/quest/quest_question.dart';

final List<QuestQuestion> questQuestions = [
  const QuestQuestion(
    title: 'Does your family have a health insurance policy?',
    shortTitle: 'Does your family have a health insurance…',
    options: [
      QuestOption(label: 'Yes, with ₹10L+ cover', isGap: false),
      QuestOption(label: 'Yes, but under ₹5L'),
      QuestOption(label: 'Only employer cover'),
      QuestOption(label: 'No health cover at all'),
    ],
  ),
  const QuestQuestion(
    title: 'Is your income covered if you were to pass away?',
    shortTitle: 'Is your income covered if you were to pa…',
    options: [
      QuestOption(label: 'Yes, ₹1Cr+ term plan', isGap: false),
      QuestOption(label: 'Yes, under ₹50L'),
      QuestOption(label: 'Only employer benefit'),
      QuestOption(label: 'No life cover'),
    ],
  ),
  const QuestQuestion(
    title: 'Are both your parents covered by health insurance?',
    shortTitle: 'Are both your parents covered by health …',
    options: [
      QuestOption(label: 'Yes, ₹10L+ cover each', isGap: false),
      QuestOption(label: 'Yes, but under ₹5L each'),
      QuestOption(label: 'Only one parent covered'),
      QuestOption(label: 'No cover for parents'),
    ],
  ),
  const QuestQuestion(
    title: 'Do you have critical illness cover?',
    shortTitle: 'Do you have critical illness cover?',
    options: [
      QuestOption(label: 'Yes, ₹25L+ cover', isGap: false),
      QuestOption(label: 'Yes, under ₹10L'),
      QuestOption(label: 'Only employer cover'),
      QuestOption(label: 'No critical illness cover'),
    ],
  ),
  const QuestQuestion(
    title: 'Are all your vehicles insured with comprehensive cover?',
    shortTitle: 'Are all your vehicles insured with compr…',
    options: [
      QuestOption(label: 'Yes, all comprehensive', isGap: false),
      QuestOption(label: 'Some third-party only'),
      QuestOption(label: 'Only mandatory cover'),
      QuestOption(label: 'Not all vehicles insured'),
    ],
  ),
];
