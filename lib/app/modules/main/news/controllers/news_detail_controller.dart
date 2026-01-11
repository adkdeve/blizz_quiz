import 'package:get/get.dart';
import '../../../../data/models/news_detail_model.dart';

class NewsDetailController extends GetxController {
  final Map<int, NewsDetail> articles = {
    1: NewsDetail(
      id: 1,
      title: "Competition week - win \$250",
      date: "Oct 13, 2025",
      author: "Blizz",
      image: "assets/news1.png",
      content: [
        "This week we're running a Referral Rally—and yes, there's a \$250 prize up for grabs!",
        "All you have to do is invite 3 or more friends who subscribe. Do that, and you're automatically in the draw. Easy.",
        "How it works (super simple):",
        "Copy your unique link.",
        "Share it with friends, group chats, your barber—anyone you think will love BLIZZ.",
        "When they sign up and subscribe using your link, you both win. They get perks, and you get entries into the \$250 draw.",
        "The more friends you invite, the better your chances. It's that simple.",
        "The draw happens next Monday, so don't wait. Start inviting today and let's see who takes home that sweet \$250!",
        "Good luck, and may the referrals be ever in your favor! 🎉",
      ],
    ),
    2: NewsDetail(
      id: 2,
      title: "Soon Even More BLIZZERS Will Win More Prizes!",
      date: "Aug 30, 2025",
      author: "Blizz",
      image: "assets/news2.png",
      content: [
        "Hello BLIZZERS,",
        "Starting from week 37, even more BLIZZERS will be winning money on the daily quiz!",
        "Instead of only a few big winners, we're expanding the prize pool to reward more players every single day.",
        "Here's what's changing:",
        "More daily winners: Top 10 players will now win cash prizes instead of just top 5.",
        "Increased prize pool: We're adding an extra \$2,000 to the daily prize distribution.",
        "Better odds: With more winners, your chances of earning money improve significantly.",
        "Weekly bonuses: Consistent performers throughout the week will receive bonus rewards.",
        "This is our way of saying thank you for being part of the BLIZZ community. We want more of you to share in the success and rewards.",
        "Keep playing, keep winning, and watch your earnings grow!",
        "See you in the quiz! ⚡",
      ],
    ),
    // Add other articles...
  };

  NewsDetail getArticle(int id) => articles[id] ?? articles[1]!;
}
