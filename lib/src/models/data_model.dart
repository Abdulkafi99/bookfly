class DataModel {
  int? id;
  String? name;
  String? firstTeam;
  String? secondTeam;
  String? time;
  String? stadium;
  String? country;
  String? city;
  String? picture;
  int? distance;
  int? numOfRoom;
  int? price;
  int? numOfSingleRoom;
  int? priceOfSingleRoom;
  int? numOfDoubleRoom;
  int? priceOfDoubleRoom;
  int? rate;

  DataModel(
      {this.id,
      this.name,
      this.firstTeam,
      this.secondTeam,
      this.time,
      this.stadium,
      this.country,
      this.city,
      this.picture,
      this.distance,
      this.numOfRoom,
      this.price,
      this.numOfSingleRoom,
      this.priceOfSingleRoom,
      this.numOfDoubleRoom,
      this.priceOfDoubleRoom,
      this.rate});

  DataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    firstTeam = json['first_team'];
    secondTeam = json['second_team'];
    time = json['time'];
    stadium = json['stadium'];
    country = json['country'];
    city = json['city'];
    picture = json['picture'];
    distance = json['distance'];
    numOfRoom = json['number_of_room'];
    price = json['price'];
    numOfSingleRoom = json['numOfSingleRoom'];
    priceOfSingleRoom = json['priceOfSingleRoom'];
    numOfDoubleRoom = json['numOfDoubleRoom'];
    priceOfDoubleRoom = json['priceOfDoubleRoom'];
    rate = json['rate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['first_team'] = this.firstTeam;
    data['second_team'] = this.secondTeam;
    data['time'] = this.time;
    data['stadium'] = this.stadium;
    data['country'] = this.country;
    data['city'] = this.city;
    data['picture'] = this.picture;
    data['distance'] = this.distance;
    data['number_of_room'] = this.numOfRoom;
    data['price'] = this.price;
    data['numOfSingleRoom'] = this.numOfSingleRoom;
    data['priceOfSingleRoom'] = this.priceOfSingleRoom;
    data['numOfDoubleRoom'] = this.numOfDoubleRoom;
    data['priceOfDoubleRoom'] = this.priceOfDoubleRoom;
    data['rate'] = this.rate;
    return data;
  }
}
