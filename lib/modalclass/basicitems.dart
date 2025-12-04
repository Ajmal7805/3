
class BasicItems {
  final String id;
  final String name;
  final String price;

  BasicItems({required this.id, required this.name, required this.price});

  Map<String, dynamic> tomap() {
    return {'basicitemname': name, 'Basicitemid': id, 'Basicitemprice': price};
  }
}
