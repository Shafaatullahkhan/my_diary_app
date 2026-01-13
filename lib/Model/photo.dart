class Photo {
  int? id;
  late String photoName;

  Photo({required this.id, required this.photoName, required String imageBase64});

  Map<String, dynamic> toMap() {
    var map = <String, dynamic>{'id': id, 'photoName': photoName};
    return map;
  }

  Photo.fromMap(Map<String, dynamic> map) {
    id = map['id'];
    photoName = map['photoName'];
  }
}
