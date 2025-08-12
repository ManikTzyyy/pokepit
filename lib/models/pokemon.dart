class Pokemon{
  String? name;
  List<String>? skills;
  Map<String, dynamic>? power;
  int? lvl;
  String? img;

  Pokemon({this.name, this.skills, this.power, this.lvl, this.img});

  Pokemon.fromJson(Map<String, dynamic> json){
    name = json['name'];
    skills = List<String>.from(json['skills']);
    power = json['power'];
    lvl = json['level'];
    img = json['img'];
  }

}