
class Target {
  final String id;
  final String judul;
  bool selesai;
  final DateTime? tenggat;

  Target({
    required this.id,
    required this.judul,
    this.selesai = false,
    this.tenggat,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'judul': judul,
      'selesai': selesai,
      'tenggat': tenggat?.toIso8601String(),
    };
  }

  factory Target.fromJson(Map<String, dynamic> json) {
    return Target(
      id: json['id'],
      judul: json['judul'],
      selesai: json['selesai'] ?? false,
      tenggat: json['tenggat'] != null
          ? DateTime.parse(json['tenggat'])
          : null,
    );
  }
}
