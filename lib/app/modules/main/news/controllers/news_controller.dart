import 'package:get/get.dart';
import '../../../../data/models/news_model.dart';

class NewsController extends GetxController {
  var searchQuery = ''.obs;

  final articles = <NewsArticle>[
    NewsArticle(
      id: 1,
      title: "Competition week - win \$250",
      date: "Oct 13, 2025",
      description: "This week we're running a Referral Rally—and yes, there's a \$250 prize up for grabs! All you have to do is invite 3 or more friends...",
      image: "assets/news1.png",
      category: "Competition",
    ),
    NewsArticle(
      id: 2,
      title: "Soon Even More BLIZZERS Will Win More Prizes!",
      date: "Aug 30, 2025",
      description: "Hello BLIZZERS, Starting from week 37, even more BLIZZERS will be winning money on the daily quiz! Instead of only a few big winners, we're...",
      image: "assets/news2.png",
      category: "Announcement",
    ),
    NewsArticle(
      id: 3,
      title: "Win Real Money Playing Trivia!",
      date: "Sep 15, 2025",
      description: "Join thousands of players competing daily for real cash prizes. Answer questions correctly and climb the leaderboard to maximize your earnings...",
      image: "assets/news1.png",
      category: "Competition",
    ),
    NewsArticle(
      id: 4,
      title: "New Weekly Tournament Format",
      date: "Oct 1, 2025",
      description: "We're excited to announce changes to our weekly tournament structure. More winners, bigger prizes, and better chances to earn money every day...",
      image: "assets/news2.png",
      category: "Update",
    ),
  ];

  RxList<NewsArticle> get filteredArticles => RxList(
    articles
        .where((a) =>
    a.title.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
        a.description.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList(),
  );

  void updateSearch(String value) {
    searchQuery.value = value;
  }
}
