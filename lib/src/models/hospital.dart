class HospitalModel {
  int? id;
  String? name;
  String? country;
  String? city;
  int? numOfSingleRoom;
  int? priceOfSingleRoom;
  int? numOfDoubleRoom;
  int? priceOfDoubleRoom;
  int? rate;
  String? date;

  HospitalModel(
      {this.id,
      this.name,
      this.country,
      this.city,
      this.numOfSingleRoom,
      this.priceOfSingleRoom,
      this.numOfDoubleRoom,
      this.priceOfDoubleRoom,
      this.rate,
      this.date});

  HospitalModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    country = json['country'];
    city = json['city'];
    numOfSingleRoom = json['num_of_single_room'];
    priceOfSingleRoom = json['price_of_single_room'];
    numOfDoubleRoom = json['num_of_double_room'];
    priceOfDoubleRoom = json['price_of_double_room'];
    rate = json['rate'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['country'] = this.country;
    data['city'] = this.city;
    data['num_of_single_room'] = this.numOfSingleRoom;
    data['price_of_single_room'] = this.priceOfSingleRoom;
    data['num_of_double_room'] = this.numOfDoubleRoom;
    data['price_of_double_room'] = this.priceOfDoubleRoom;
    data['rate'] = this.rate;
    data['date'] = this.date;
    return data;
  }
}
