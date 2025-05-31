class DirectLinkModel {
  int? _id;
  String? _name;
  String? _image;
  String? _link;
  int? _status;
  String? _createdAt;
  String? _updatedAt;
  String? _imageFullPath;
  List<dynamic>? _translations;

  DirectLinkModel({
    int? id,
    String? name,
    String? image,
    String? link,
    int? status,
    String? createdAt,
    String? updatedAt,
    String? imageFullPath,
    List<dynamic>? translations,
  }) {
    _id = id;
    _name = name;
    _image = image;
    _link = link;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _imageFullPath = imageFullPath;
    _translations = translations;
  }

  int? get id => _id;
  String? get name => _name;
  String? get image => _image;
  String? get link => _link;
  int? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get imageFullPath => _imageFullPath;
  List<dynamic>? get translations => _translations;

  DirectLinkModel.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _name = json['name'];
    _image = json['image'];
    _link = json['link'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _imageFullPath = json['image_fullpath'];
    _translations = json['translations'] ?? [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = _id;
    data['name'] = _name;
    data['image'] = _image;
    data['link'] = _link;
    data['status'] = _status;
    data['created_at'] = _createdAt;
    data['updated_at'] = _updatedAt;
    data['image_fullpath'] = _imageFullPath;
    data['translations'] = _translations;
    return data;
  }
}
