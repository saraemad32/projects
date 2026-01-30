class Products {
  int? bestSeller;
  String? description;
  int? id;
  String? image_path;
  bool? isFavorite;
  String? name;
  double? price;
  double? rating;

  Products(
      {this.bestSeller,
        this.description,
         this.id,
        this.image_path,
        this.isFavorite,
        this.name,
        this.price,
        this.rating});

  Products.fromJson(Map<String, dynamic> json) {
    bestSeller = json['best_seller'];
    description = json['description'];
    id = json['id'];
    image_path = json['image_path'];
    isFavorite = json['is_favorite'];
    name = json['name'];
    price = json['price'];
    rating = json['rating'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['best_seller'] = this.bestSeller;
    data['description'] = this.description;
    data['id'] = this.id;
    data['image_path'] = this..image_path ;
    data['is_favorite'] = this.isFavorite;
    data['name'] = this.name;
    data['price'] = this.price;
    data['rating'] = this.rating;
    return data;
  }
}