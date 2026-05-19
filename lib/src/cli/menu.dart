import '../../src/cli/input_helper.dart';
import '../../src/data/database.dart';
import '../../src/data/repo/cars_repo.dart';
import '../../src/data/repo/clients_repo.dart';
import '../../src/data/repo/managers_repo.dart';
import '../../src/data/repo/orders_repo.dart';
import '../../src/data/repo/testdrives_repo.dart';
import '../../src/domain/models/car.dart';
import '../../src/domain/models/client.dart';
import '../../src/domain/models/manager.dart';
import '../../src/domain/models/order.dart';
import '../../src/domain/models/testdrive.dart';
import '../../src/domain/validators/number_validators.dart';
import '../../src/domain/validators/text_validators.dart';

class Menu {
  final SalonDatabase database;

  Menu(this.database);

  void run() {
    final clientsRepo = ClientsRepo(database.db);
    final carsRepo = CarsRepo(database.db);
    final managersRepo = ManagersRepo(database.db);
    final ordersRepo = OrdersRepo(database.db);
    final testDrivesRepo = TestDrivesRepo(database.db);

    while (true) {
      print('\n=== Меню ===');
      print('1. Показать всё из БД');
      print('2. Добавить примерные данные');
      print('0. Выход');

      final choice = InputHelper.askString(
        'Выберите пункт',
        TextValidators.trimmedNonEmpty,
      );

      switch (choice) {
        case '1':
          print('\n--- Клиенты ---');
          for (final client in clientsRepo.getClients()) {
            print(client);
          }

          print('\n--- Автомобили ---');
          for (final car in carsRepo.getCars()) {
            print(car);
          }

          print('\n--- Менеджеры ---');
          for (final manager in managersRepo.getManagers()) {
            print(manager);
          }

          print('\n--- Заказы ---');
          for (final order in ordersRepo.getOrders()) {
            print(order);
          }

          print('\n--- Тест-драйвы ---');
          for (final testDrive in testDrivesRepo.getTestDrives()) {
            print(testDrive);
          }
          break;

        case '2':
          _seedExampleData(clientsRepo, carsRepo, managersRepo, ordersRepo, testDrivesRepo);
          print('Примерные данные добавлены');
          break;

        case '0':
          database.close();
          print('БД закрыта');
          return;

        default:
          print('Неизвестная команда');
      }
    }
  }

  void _seedExampleData(
    ClientsRepo clientsRepo,
    CarsRepo carsRepo,
    ManagersRepo managersRepo,
    OrdersRepo ordersRepo,
    TestDrivesRepo testDrivesRepo,
  ) {
    final client = Client(id: 'c1', name: 'Иван', surname: 'Петров', phoneNumber: '89001234567');
    final car = Car(
      id: 'car1',
      brand: 'Zeekr',
      model: '001',
      licensePlate: 'А001АА',
      year: 2024,
      price: 3500000,
      available: true,
    );
    final manager = Manager(
      id: 'm1',
      name: 'Александр',
      surname: 'Иванов',
      phoneNumber: '89001111111',
      email: 'alex@zeekr.ru',
      hireDate: DateTime(2023, 1, 15),
    );
    final order = Order(
      id: 'o1',
      clientId: client.id,
      carId: car.id,
      managerId: manager.id,
      orderDate: DateTime.now(),
      deliveryDate: DateTime.now().add(const Duration(days: 30)),
      status: 'pending',
      totalPrice: 3500000,
    );
    final testDrive = TestDrive(
      id: 't1',
      clientId: client.id,
      carId: car.id,
      managerId: manager.id,
      testDriveDate: DateTime.now().add(const Duration(hours: 2)),
      durationMinutes: 30,
      status: 'scheduled',
    );

    if (clientsRepo.getClientById(client.id) == null) {
      clientsRepo.insertClient(client);
    }
    if (carsRepo.getCarById(car.id) == null) {
      carsRepo.insertCar(car);
    }
    if (managersRepo.getManagerById(manager.id) == null) {
      managersRepo.insertManager(manager);
    }
    if (ordersRepo.getOrderById(order.id) == null) {
      ordersRepo.insertOrder(order);
    }
    if (testDrivesRepo.getTestDriveById(testDrive.id) == null) {
      testDrivesRepo.insertTestDrive(testDrive);
    }
  }
}
