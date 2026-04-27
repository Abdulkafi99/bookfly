class HotelModel {
  int? id;
  String? name;
  String? country;
  String? city;
  String? startDate;
  String? endDate;
  int? numOfSingleRoom;
  int? priceOfSingleRoom;
  int? numOfDoubleRoom;
  int? priceOfDoubleRoom;
  int? rate;
  String? date;

  HotelModel(
      {this.id,
      this.name,
      this.country,
      this.city,
      this.startDate,
      this.endDate,
      this.numOfSingleRoom,
      this.priceOfSingleRoom,
      this.numOfDoubleRoom,
      this.priceOfDoubleRoom,
      this.rate,
      this.date});

  HotelModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    country = json['country'];
    city = json['city'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    numOfSingleRoom = json['num_of_single_room'];
    priceOfSingleRoom = json['price_of_single_room'];
    numOfDoubleRoom = json['num_of_double_room'];
    priceOfDoubleRoom = json['price_of_double_room'];
    rate = json['rate'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
    data['country'] = country;
    data['city'] = city;
    data['end_date'] = this.endDate;
    data['num_of_single_room'] = numOfSingleRoom;
    data['price_of_single_room'] = priceOfSingleRoom;
    data['num_of_double_room'] = numOfDoubleRoom;
    data['price_of_double_room'] = priceOfDoubleRoom;
    data['rate'] = rate;
    data['date'] = date;
    return data;
  }
}
