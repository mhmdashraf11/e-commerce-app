class CategoryModel {
  final String slug;
  final String name;
  final String url;
  String? thumbnail;

  CategoryModel({
    required this.slug,
    required this.name,
    required this.url,
    this.thumbnail,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      slug: json['slug'],
      name: json['name'],
      url: json['url'],
    );
  }
}
