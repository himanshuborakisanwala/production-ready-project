import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:production_ready_project/features/address/data/models/address_model.dart';
import 'package:production_ready_project/features/product/data/models/product_model.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
abstract class OrderModel with _$OrderModel {
  const factory OrderModel({
    required String id,
    required List<OrderItemModel> items,
    required double totalAmount,
    required String status,
    required String createdAt,
    required AddressModel address,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
}

@freezed
abstract class OrderItemModel with _$OrderItemModel {
  const factory OrderItemModel({
    required String id,
    required ProductModel product,
    required int quantity,
    required double price,
  }) = _OrderItemModel;

  factory OrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$OrderItemModelFromJson(json);
}
