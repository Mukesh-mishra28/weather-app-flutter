class RecentCity {
  final String name;

  RecentCity(this.name);

  Map<String, dynamic> toJson() => {"name": name};

  factory RecentCity.fromJson(Map<String, dynamic> json) {
    return RecentCity(json["name"]);
  }
}