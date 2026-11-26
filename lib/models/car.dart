class Car {
  const Car({
    required this.id,
    required this.name,
    required this.brand,
    required this.pricePerDay,
    required this.rating,
    required this.imageUrl,
    required this.description,
    required this.seats,
    required this.maxSpeed,
    required this.engineOutput,
  });

  final String id;
  final String name;
  final String brand;
  final int pricePerDay;
  final double rating;
  final String imageUrl;
  final String description;
  final int seats;
  final int maxSpeed;
  final String engineOutput;
}
