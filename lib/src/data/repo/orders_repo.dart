import '../../domain/models/order.dart';
import 'package:sqlite3/sqlite3.dart';

class OrdersRepo {
  final Database db;

  OrdersRepo(this.db);

  void insertOrder(Order order) {
    db.execute(
      'INSERT INTO orders (id, client_id, car_id, manager_id, order_date, delivery_date, status, total_price) VALUES (?, ?, ?, ?, ?, ?, ?, ?);',
      [order.id, order.clientId, order.carId, order.managerId, order.orderDate.toIso8601String(), order.deliveryDate.toIso8601String(), order.status, order.totalPrice],
    );
  }

  List<Order> getOrders() {
    final result = db.select('SELECT * FROM orders;');
    return result.map((row) => Order.fromMap(row)).toList();
  }

  List<Order> getOrdersByClient(String clientId) {
    final result = db.select('SELECT * FROM orders WHERE client_id = ?;', [clientId]);
    return result.map((row) => Order.fromMap(row)).toList();
  }

  List<Order> getOrdersByStatus(String status) {
    final result = db.select('SELECT * FROM orders WHERE status = ?;', [status]);
    return result.map((row) => Order.fromMap(row)).toList();
  }

  Order? getOrderById(String id) {
    final result = db.select('SELECT * FROM orders WHERE id = ?;', [id]);
    return result.isNotEmpty ? Order.fromMap(result.first) : null;
  }

  void updateOrder(Order order) {
    db.execute(
      'UPDATE orders SET client_id = ?, car_id = ?, manager_id = ?, order_date = ?, delivery_date = ?, status = ?, total_price = ? WHERE id = ?;',
      [order.clientId, order.carId, order.managerId, order.orderDate.toIso8601String(), order.deliveryDate.toIso8601String(), order.status, order.totalPrice, order.id],
    );
  }

  void deleteOrder(String id) {
    db.execute('DELETE FROM orders WHERE id = ?;', [id]);
  }
}
