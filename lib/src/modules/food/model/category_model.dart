class CategoryModel {
    CategoryModel({
        required this.id,
        required this.name,
        required this.createdAt,
    });

    final int? id;
    final String? name;
    final String? createdAt;

    factory CategoryModel.fromJson(Map<String, dynamic> json){ 
        return CategoryModel(
            id: json["id"],
            name: json["name"],
            createdAt: json["created_at"],
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "created_at": createdAt,
    };

}
