class Province {
  late String governate;
  late List<String> provinces;

  Province({required this.governate, required this.provinces});
  factory Province.fromJson({required Map<String, List<String>> json}) {
    return Province(governate: json['governate'].toString(), provinces: []);
  }
}
