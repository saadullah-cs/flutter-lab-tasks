/// userId : 1
/// id : 1
/// title : "sunt aut facere repellat provident occaecati excepturi optio reprehenderit"
/// body : "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto"

class GetModel {
  final num? userId;
  final num? id;
  final String? title;
  final String? body;

  GetModel({
    this.userId,
    this.id,
    this.title,
    this.body,
  });

  factory GetModel.fromJson(Map<String, dynamic> json) {
    return GetModel(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}