class NewsDetail {
  final int id;
  final String title;
  final String date;
  final String author;
  final String image;
  final List<String> content;

  NewsDetail({
    required this.id,
    required this.title,
    required this.date,
    required this.author,
    required this.image,
    required this.content,
  });
}
