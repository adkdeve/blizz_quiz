import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FAQView extends StatefulWidget {
  final VoidCallback onBack;

  const FAQView({super.key, required this.onBack});

  @override
  State<FAQView> createState() => _FAQViewState();
}

class _FAQViewState extends State<FAQView> {
  int? openIndex; // Tracks the currently opened FAQ

  final faqData = [
    {
      'question': 'Can I join BLIZZ for free?',
      'answer':
      'Yes! You can join BLIZZ for free and participate in daily quizzes. However, premium membership unlocks additional features, higher earning potential, and exclusive tournaments.',
    },
    {
      'question': 'Do we offer a free trial?',
      'answer':
      'Yes. Sign up for our premium membership and the first 7 days are 100% free. After that, it costs \$5 per week. You can cancel anytime, even during the trial.',
    },
    {
      'question': 'How much can I win?',
      'answer':
      'Daily prizes range from \$5 to \$125, with a total daily prize pool of \$5,000. Weekly tournaments offer even bigger rewards, up to \$450 for top performers.',
    },
    {
      'question': 'How can I join the rewarded quiz?',
      'answer':
      'Log in daily at 12:00 PM when the quiz goes live. Tap "Start Quiz Now", answer quickly and accurately, and compete for prizes based on your score and speed.',
    },
    {
      'question': 'How can I earn money by inviting friends?',
      'answer':
      'Share your referral link. When friends subscribe using your link, you earn \$15 per referral and continue earning 50% of their quiz winnings while they stay active!',
    },
    {
      'question': 'Do I win if my friends win?',
      'answer':
      'Yes! You earn 50% of your referred friends\' quiz winnings in addition to the \$15 referral bonus.',
    },
    {
      'question': 'How often are quizzes held?',
      'answer':
      'Rewarded quizzes take place daily at 12:00 PM. Each has 10 questions across various categories.',
    },
    {
      'question': 'How are winners determined?',
      'answer':
      'Based on accuracy and speed. Correct answers give points; fastest correct players rank higher.',
    },
    {
      'question': 'Can I change my subscription plan?',
      'answer':
      'Yes. Go to Profile → Subscription to upgrade, downgrade, or cancel anytime. Changes apply next cycle.',
    },
    {
      'question': 'How do I withdraw my winnings?',
      'answer':
      'Withdraw once you reach \$10. Tap Profile → Earnings → Withdraw, and select PayPal, bank transfer, or gift card.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0820),
        elevation: 0,
        leading: IconButton(
          onPressed: widget.onBack,
          icon:
          const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        ),
        title: const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Frequently Asked ',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              TextSpan(
                text: 'Questions',
                style: TextStyle(
                  color: Color(0xFF6C5CE7),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          // FAQ Accordion
          ...faqData.asMap().entries.map(
                (entry) => _FAQItem(
              index: entry.key,
              question: entry.value['question']!,
              answer: entry.value['answer']!,
              isOpen: openIndex == entry.key,
              onToggle: (isOpening) {
                setState(() {
                  openIndex = isOpening ? entry.key : null;
                });
              },
            )
                .animate()
                .fadeIn(delay: (entry.key * 100).ms)
                .slideY(begin: 0.2, duration: 300.ms),
          ),

          const SizedBox(height: 24),

          // Help Section
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6C5CE7), Color(0xFFA78BFA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  'Still have questions?',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Our support team is here to help you 24/7',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Add contact support action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF6C5CE7),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Contact Support'),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
        ],
      ),
    );
  }
}

class _FAQItem extends StatelessWidget {
  final int index;
  final String question;
  final String answer;
  final bool isOpen;
  final ValueChanged<bool> onToggle;

  const _FAQItem({
    required this.index,
    required this.question,
    required this.answer,
    required this.isOpen,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1535),
        border: Border.all(
          color: isOpen ? const Color(0xFF6C5CE7) : const Color(0xFF2D2055),
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => onToggle(!isOpen),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      question,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 200),
                    turns: isOpen ? 0.5 : 0.0, // rotates arrow
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 250),
                firstChild: const SizedBox.shrink(),
                secondChild: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    answer,
                    style: const TextStyle(
                      color: Color(0xFFA0A0B8),
                      height: 1.4,
                    ),
                  ),
                ),
                crossFadeState: isOpen
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
