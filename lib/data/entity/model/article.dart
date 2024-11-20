class Article {
  String id;
  String link;
  bool isApproved;
  String? creator;
  String? createdBy;
  DateTime? createdAt;

  Article({
    required this.id,
    required this.link,
    required this.isApproved,
    required this.creator,
    required this.createdBy,
    required this.createdAt,
  });

  factory Article.fromJson(String id, Map<String, dynamic> json) => Article(
        id: id,
        link: json["link"],
        creator: json["creator"],
        createdBy: json["created_by"],
        isApproved: json["is_approved"] ?? false,
        createdAt: json["created_at"]?.toDate(),
      );
}
