import 'dart:convert';

import 'package:intl/intl.dart';

class NewsApiResonse {
  String? status;
  int? totalResults;
  List<Article>? articles;

  NewsApiResonse({
    this.status,
    this.totalResults,
    this.articles,
  });

  factory NewsApiResonse.fromRawJson(String str) =>
      NewsApiResonse.fromJson(json.decode(str) as Map<String, dynamic>);

  String toRawJson() => json.encode(toJson());

  factory NewsApiResonse.fromJson(Map<String, dynamic> json) => NewsApiResonse(
        status: json['status'] as String?,
        totalResults: json['totalResults'] as int?,
        articles: json['articles'] == null
            ? null
            : List<Article>.from(
                (json['articles'] as List)
                    .map((x) => Article.fromJson(x as Map<String, dynamic>)),
              ),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'totalResults': totalResults,
        'articles': articles == null
            ? null
            : List<dynamic>.from(articles!.map((x) => x.toJson())),
      };
}

class Article {
  Source? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  DateTime? publishedAt;
  String? content;

  Article({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Article.fromRawJson(String str) =>
      Article.fromJson(json.decode(str) as Map<String, dynamic>);

  String toRawJson() => json.encode(toJson());

  factory Article.fromJson(Map<String, dynamic> json) => Article(
        source: json['source'] == null
            ? null
            : Source.fromJson(json['source'] as Map<String, dynamic>),
        author: json['author'] as String?,
        title: json['title'] as String?,
        description: json['description'] as String?,
        url: json['url'] as String?,
        urlToImage: json['urlToImage'] as String?,
        publishedAt: json['publishedAt'] == null
            ? null
            : DateTime.parse(json['publishedAt'] as String),
        content: json['content'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'source': source?.toJson(),
        'author': author,
        'title': title,
        'description': description,
        'url': url,
        'urlToImage': urlToImage,
        'publishedAt': publishedAt?.toIso8601String(),
        'content': content,
      };

  String getTime() {
    if (publishedAt == null) return '';
    return DateFormat('dd MMMM yyyy h:mm').format(publishedAt!);
  }

  String getDateOnly() {
    if (publishedAt == null) return '';
    return DateFormat('dd MMMM yyyy').format(publishedAt!);
  }
}

class Source {
  String? id;
  String? name;

  Source({this.id, this.name});

  factory Source.fromRawJson(String str) =>
      Source.fromJson(json.decode(str) as Map<String, dynamic>);

  String toRawJson() => json.encode(toJson());

  factory Source.fromJson(Map<String, dynamic> json) => Source(
        id: json['id'] as String?,
        name: json['name'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}
