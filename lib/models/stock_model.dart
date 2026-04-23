import 'package:equatable/equatable.dart';

class Stock extends Equatable {
  final String id;
  final String symbol;
  final String exchange;
  final double price;
  final double change;
  final double changePercentage;

  const Stock({
    required this.id,
    required this.symbol,
    required this.exchange,
    required this.price,
    required this.change,
    required this.changePercentage,
  });


  Stock copyWith({
    String? id,
    String? symbol,
    String? exchange,
    double? price,
    double? change,
    double? changePercentage,
  }) {
    return Stock(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      exchange: exchange ?? this.exchange,
      price: price ?? this.price,
      change: change ?? this.change,
      changePercentage: changePercentage ?? this.changePercentage,
    );
  }

  @override
  List<Object?> get props => [
    id,
    symbol,
    exchange,
    price,
    change,
    changePercentage,
  ];
}
