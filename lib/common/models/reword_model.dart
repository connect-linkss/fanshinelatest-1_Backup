class RewordModel {
  int? _id;
  int? _userId;
  int? _fromId;
  String? _balance;
  int? _orderId;
  String? _createdAt;

  RewordModel(
      {int? id,int? userId,int? fromId,String? createdAt,String? balance,int? orderId}) {
    _id = id;
    _userId = userId;
    _createdAt = createdAt;
    _fromId = fromId;
    _balance = balance;
    _orderId = orderId;
  }

  int? get id => _id;
  int? get userId => _userId;
  int? get fromId => _fromId;
  String? get balance => _balance;
  int? get orderId => _orderId;
  String? get createdAt => _createdAt;

  RewordModel.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _createdAt = json['created_at'];
    _userId = json['user_id'] != null ? int.tryParse(json['user_id'].toString()) : null;
    _fromId = json['from_user_id'] != null ? int.tryParse(json['from_user_id'].toString()) : null;
    _balance = json['balance'];
    _orderId = json['order_id'] != null ? int.tryParse(json['order_id'].toString()) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = _id;
    data['user_id'] = _userId;
    data['from_user_id'] = _fromId;
    data['created_at'] = _createdAt;
    data['balance'] = _balance;
    data['order_id'] = _orderId;
    return data;
  }
  
}

