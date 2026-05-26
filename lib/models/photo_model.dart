class PhotoModel {
  final int photoId;       // Mengubah nama variabel dari id menjadi photoId
  final String photoTitle; // Mengubah nama variabel dari title menjadi photoTitle
  final String imageLink;  // Mengubah nama variabel dari thumbnailUrl menjadi imageLink

  PhotoModel({
    required this.photoId,
    required this.photoTitle,
    required this.imageLink,
  });

  // Menambahkan metode factory untuk mengambil data dari API JSON
  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return PhotoModel(
      photoId: json['id'] as int,
      photoTitle: json['title'] as String,
      imageLink: json['thumbnailUrl'] as String,
    );
  }
}