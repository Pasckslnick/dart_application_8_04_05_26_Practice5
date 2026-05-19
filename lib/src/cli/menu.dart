import 'dart:io';

import 'package:sqlite3/sqlite3.dart';

import '../data/database.dart';
import '../data/repo/cars_repo.dart';
import '../data/repo/clients_repo.dart';
import '../data/repo/managers_repo.dart';
import '../data/repo/orders_repo.dart';
import '../data/repo/testdrives_repo.dart';
import '../domain/models/car.dart';
import '../domain/models/client.dart';
import '../domain/models/identity.dart';
import '../domain/models/manager.dart';
import '../domain/models/order.dart';
import '../domain/models/testdrive.dart';
import '../domain/validators/number_validators.dart';
import '../domain/validators/text_validators.dart';
import 'input_helper.dart';

class Menu {
  static const _orderStatuses = ['pending', 'completed', 'cancelled'];
  static const _testDriveStatuses = ['scheduled', 'completed', 'cancelled'];
  static const _clientPrefix = 'CL';
  static const _carPrefix = 'CAR';
  static const _managerPrefix = 'MN';
  static const _orderPrefix = 'ORD';
  static const _testDrivePrefix = 'TD';

  final SalonDatabase database;

  Menu(this.database);

  void run() {
    final clientsRepo = ClientsRepo(database.db);
    final carsRepo = CarsRepo(database.db);
    final managersRepo = ManagersRepo(database.db);
    final ordersRepo = OrdersRepo(database.db);
    final testDrivesRepo = TestDrivesRepo(database.db);

    while (true) {
      final choice = _askMenuChoice('Главное меню', const [
        '1. Показать всё',
        '2. Клиенты',
        '3. Автомобили',
        '4. Менеджеры',
        '5. Заказы',
        '6. Тест-драйвы',
        '0. Выход',
      ]);

      switch (choice) {
        case '1':
          _showAll(
            clientsRepo: clientsRepo,
            carsRepo: carsRepo,
            managersRepo: managersRepo,
            ordersRepo: ordersRepo,
            testDrivesRepo: testDrivesRepo,
          );
          break;
        case '2':
          _clientsMenu(clientsRepo);
          break;
        case '3':
          _carsMenu(carsRepo);
          break;
        case '4':
          _managersMenu(managersRepo);
          break;
        case '5':
          _ordersMenu(
            ordersRepo: ordersRepo,
            clientsRepo: clientsRepo,
            carsRepo: carsRepo,
            managersRepo: managersRepo,
          );
          break;
        case '6':
          _testDrivesMenu(
            testDrivesRepo: testDrivesRepo,
            clientsRepo: clientsRepo,
            carsRepo: carsRepo,
            managersRepo: managersRepo,
          );
          break;
        case '0':
          database.close();
          print('До свидания!');
          return;
      }
    }
  }

  void _showAll({
    required ClientsRepo clientsRepo,
    required CarsRepo carsRepo,
    required ManagersRepo managersRepo,
    required OrdersRepo ordersRepo,
    required TestDrivesRepo testDrivesRepo,
  }) {
    _printSection('Клиенты', clientsRepo.getClients());
    _printSection('Автомобили', carsRepo.getCars());
    _printSection('Менеджеры', managersRepo.getManagers());
    _printSection('Заказы', ordersRepo.getOrders());
    _printSection('Тест-драйвы', testDrivesRepo.getTestDrives());
  }

  void _clientsMenu(ClientsRepo repo) {
    while (true) {
      final choice = _askMenuChoice('Клиенты', const [
        '1. Показать всех',
        '2. Показать одного',
        '3. Добавить',
        '4. Изменить',
        '5. Удалить',
        '0. Назад',
      ]);

      switch (choice) {
        case '1':
          _printItems(repo.getClients(), emptyMessage: 'Клиентов пока нет.');
          break;
        case '2':
          final client = _chooseItem(
            title: 'Выберите клиента',
            items: repo.getClients(),
          );
          if (client != null) {
            print(client);
          }
          break;
        case '3':
          final client = Client(
            id: _nextId(
              _clientPrefix,
              repo.getClients().map((item) => item.id),
            ),
            name: _askRequiredString('Имя'),
            surname: _askRequiredString('Фамилия'),
            phoneNumber: _askRequiredString('Телефон'),
          );
          repo.insertClient(client);
          print('Клиент добавлен: $client');
          break;
        case '4':
          final existing = _chooseItem(
            title: 'Выберите клиента для изменения',
            items: repo.getClients(),
          );
          if (existing == null) {
            break;
          }
          print('Текущие данные: $existing');
          repo.updateClient(
            Client(
              id: existing.id,
              name: _askRequiredString('Новое имя'),
              surname: _askRequiredString('Новая фамилия'),
              phoneNumber: _askRequiredString('Новый телефон'),
            ),
          );
          print('Клиент обновлён.');
          break;
        case '5':
          final existing = _chooseItem(
            title: 'Выберите клиента для удаления',
            items: repo.getClients(),
          );
          if (existing == null) {
            break;
          }
          _runSafely(
            () => repo.deleteClient(existing.id),
            successMessage: 'Клиент удалён.',
            foreignKeyMessage:
                'Нельзя удалить клиента, пока на него ссылаются заказы или тест-драйвы.',
          );
          break;
        case '0':
          return;
      }
    }
  }

  void _carsMenu(CarsRepo repo) {
    while (true) {
      final choice = _askMenuChoice('Автомобили', const [
        '1. Показать все',
        '2. Показать доступные',
        '3. Показать один',
        '4. Добавить',
        '5. Изменить',
        '6. Удалить',
        '0. Назад',
      ]);

      switch (choice) {
        case '1':
          _printItems(repo.getCars(), emptyMessage: 'Автомобилей пока нет.');
          break;
        case '2':
          _printItems(
            repo.getAvailableCars(),
            emptyMessage: 'Доступных автомобилей нет.',
          );
          break;
        case '3':
          final car = _chooseItem(
            title: 'Выберите автомобиль',
            items: repo.getCars(),
          );
          if (car != null) {
            print(car);
          }
          break;
        case '4':
          final car = _buildCar(
            id: _nextId(_carPrefix, repo.getCars().map((item) => item.id)),
          );
          repo.insertCar(car);
          print('Автомобиль добавлен: $car');
          break;
        case '5':
          final existing = _chooseItem(
            title: 'Выберите автомобиль для изменения',
            items: repo.getCars(),
          );
          if (existing == null) {
            break;
          }
          print('Текущие данные: $existing');
          repo.updateCar(_buildCar(id: existing.id));
          print('Автомобиль обновлён.');
          break;
        case '6':
          final existing = _chooseItem(
            title: 'Выберите автомобиль для удаления',
            items: repo.getCars(),
          );
          if (existing == null) {
            break;
          }
          _runSafely(
            () => repo.deleteCar(existing.id),
            successMessage: 'Автомобиль удалён.',
            foreignKeyMessage:
                'Нельзя удалить автомобиль, пока он используется в заказах или тест-драйвах.',
          );
          break;
        case '0':
          return;
      }
    }
  }

  void _managersMenu(ManagersRepo repo) {
    while (true) {
      final choice = _askMenuChoice('Менеджеры', const [
        '1. Показать всех',
        '2. Показать одного',
        '3. Добавить',
        '4. Изменить',
        '5. Удалить',
        '0. Назад',
      ]);

      switch (choice) {
        case '1':
          _printItems(repo.getManagers(), emptyMessage: 'Менеджеров пока нет.');
          break;
        case '2':
          final manager = _chooseItem(
            title: 'Выберите менеджера',
            items: repo.getManagers(),
          );
          if (manager != null) {
            print(manager);
          }
          break;
        case '3':
          final manager = _buildManager(
            id: _nextId(
              _managerPrefix,
              repo.getManagers().map((item) => item.id),
            ),
          );
          repo.insertManager(manager);
          print('Менеджер добавлен: $manager');
          break;
        case '4':
          final existing = _chooseItem(
            title: 'Выберите менеджера для изменения',
            items: repo.getManagers(),
          );
          if (existing == null) {
            break;
          }
          print('Текущие данные: $existing');
          repo.updateManager(_buildManager(id: existing.id));
          print('Менеджер обновлён.');
          break;
        case '5':
          final existing = _chooseItem(
            title: 'Выберите менеджера для удаления',
            items: repo.getManagers(),
          );
          if (existing == null) {
            break;
          }
          _runSafely(
            () => repo.deleteManager(existing.id),
            successMessage: 'Менеджер удалён.',
            foreignKeyMessage:
                'Нельзя удалить менеджера, пока на него ссылаются заказы или тест-драйвы.',
          );
          break;
        case '0':
          return;
      }
    }
  }

  void _ordersMenu({
    required OrdersRepo ordersRepo,
    required ClientsRepo clientsRepo,
    required CarsRepo carsRepo,
    required ManagersRepo managersRepo,
  }) {
    while (true) {
      final choice = _askMenuChoice('Заказы', const [
        '1. Показать все',
        '2. Показать один',
        '3. Фильтр по клиенту',
        '4. Фильтр по статусу',
        '5. Добавить',
        '6. Изменить',
        '7. Удалить',
        '0. Назад',
      ]);

      switch (choice) {
        case '1':
          _printItems(
            ordersRepo.getOrders(),
            emptyMessage: 'Заказов пока нет.',
          );
          break;
        case '2':
          final order = _chooseItem(
            title: 'Выберите заказ',
            items: ordersRepo.getOrders(),
          );
          if (order != null) {
            print(order);
          }
          break;
        case '3':
          final client = _chooseItem(
            title: 'Выберите клиента',
            items: clientsRepo.getClients(),
          );
          if (client == null) {
            break;
          }
          _printItems(
            ordersRepo.getOrdersByClient(client.id),
            emptyMessage: 'Заказов для этого клиента нет.',
          );
          break;
        case '4':
          final status = _askStatus('Статус заказа', _orderStatuses);
          _printItems(
            ordersRepo.getOrdersByStatus(status),
            emptyMessage: 'Заказов с таким статусом нет.',
          );
          break;
        case '5':
          final order = _buildOrder(
            id: _nextId(
              _orderPrefix,
              ordersRepo.getOrders().map((item) => item.id),
            ),
            clientsRepo: clientsRepo,
            carsRepo: carsRepo,
            managersRepo: managersRepo,
          );
          ordersRepo.insertOrder(order);
          print('Заказ добавлен: $order');
          break;
        case '6':
          final existing = _chooseItem(
            title: 'Выберите заказ для изменения',
            items: ordersRepo.getOrders(),
          );
          if (existing == null) {
            break;
          }
          print('Текущие данные: $existing');
          ordersRepo.updateOrder(
            _buildOrder(
              id: existing.id,
              clientsRepo: clientsRepo,
              carsRepo: carsRepo,
              managersRepo: managersRepo,
            ),
          );
          print('Заказ обновлён.');
          break;
        case '7':
          final existing = _chooseItem(
            title: 'Выберите заказ для удаления',
            items: ordersRepo.getOrders(),
          );
          if (existing == null) {
            break;
          }
          ordersRepo.deleteOrder(existing.id);
          print('Заказ удалён.');
          break;
        case '0':
          return;
      }
    }
  }

  void _testDrivesMenu({
    required TestDrivesRepo testDrivesRepo,
    required ClientsRepo clientsRepo,
    required CarsRepo carsRepo,
    required ManagersRepo managersRepo,
  }) {
    while (true) {
      final choice = _askMenuChoice('Тест-драйвы', const [
        '1. Показать все',
        '2. Показать один',
        '3. Фильтр по клиенту',
        '4. Фильтр по статусу',
        '5. Добавить',
        '6. Изменить',
        '7. Удалить',
        '0. Назад',
      ]);

      switch (choice) {
        case '1':
          _printItems(
            testDrivesRepo.getTestDrives(),
            emptyMessage: 'Тест-драйвов пока нет.',
          );
          break;
        case '2':
          final drive = _chooseItem(
            title: 'Выберите тест-драйв',
            items: testDrivesRepo.getTestDrives(),
          );
          if (drive != null) {
            print(drive);
          }
          break;
        case '3':
          final client = _chooseItem(
            title: 'Выберите клиента',
            items: clientsRepo.getClients(),
          );
          if (client == null) {
            break;
          }
          _printItems(
            testDrivesRepo.getTestDrivesByClient(client.id),
            emptyMessage: 'Тест-драйвов для этого клиента нет.',
          );
          break;
        case '4':
          final status = _askStatus('Статус тест-драйва', _testDriveStatuses);
          _printItems(
            testDrivesRepo.getTestDrivesByStatus(status),
            emptyMessage: 'Тест-драйвов с таким статусом нет.',
          );
          break;
        case '5':
          final testDrive = _buildTestDrive(
            id: _nextId(
              _testDrivePrefix,
              testDrivesRepo.getTestDrives().map((item) => item.id),
            ),
            clientsRepo: clientsRepo,
            carsRepo: carsRepo,
            managersRepo: managersRepo,
          );
          testDrivesRepo.insertTestDrive(testDrive);
          print('Тест-драйв добавлен: $testDrive');
          break;
        case '6':
          final existing = _chooseItem(
            title: 'Выберите тест-драйв для изменения',
            items: testDrivesRepo.getTestDrives(),
          );
          if (existing == null) {
            break;
          }
          print('Текущие данные: $existing');
          testDrivesRepo.updateTestDrive(
            _buildTestDrive(
              id: existing.id,
              clientsRepo: clientsRepo,
              carsRepo: carsRepo,
              managersRepo: managersRepo,
            ),
          );
          print('Тест-драйв обновлён.');
          break;
        case '7':
          final existing = _chooseItem(
            title: 'Выберите тест-драйв для удаления',
            items: testDrivesRepo.getTestDrives(),
          );
          if (existing == null) {
            break;
          }
          testDrivesRepo.deleteTestDrive(existing.id);
          print('Тест-драйв удалён.');
          break;
        case '0':
          return;
      }
    }
  }

  Car _buildCar({required String id}) {
    return Car(
      id: id,
      brand: _askRequiredString('Марка'),
      model: _askRequiredString('Модель'),
      licensePlate: _askRequiredString('Госномер'),
      year: InputHelper.askInt('Год выпуска', NumberValidators.positiveInt),
      price: InputHelper.askDouble('Цена', NumberValidators.positive),
      available: _askYesNo('Автомобиль доступен?'),
    );
  }

  Manager _buildManager({required String id}) {
    return Manager(
      id: id,
      name: _askRequiredString('Имя'),
      surname: _askRequiredString('Фамилия'),
      phoneNumber: _askRequiredString('Телефон'),
      email: _askRequiredString('Email'),
      hireDate: _askDate('Дата найма (ГГГГ-ММ-ДД)'),
    );
  }

  Order _buildOrder({
    required String id,
    required ClientsRepo clientsRepo,
    required CarsRepo carsRepo,
    required ManagersRepo managersRepo,
  }) {
    return Order(
      id: id,
      clientId: _chooseRequiredItem(
        title: 'Выберите клиента',
        items: clientsRepo.getClients(),
      ).id,
      carId: _chooseRequiredItem(
        title: 'Выберите автомобиль',
        items: carsRepo.getCars(),
      ).id,
      managerId: _chooseRequiredItem(
        title: 'Выберите менеджера',
        items: managersRepo.getManagers(),
      ).id,
      orderDate: _askDate('Дата заказа (ГГГГ-ММ-ДД)'),
      deliveryDate: _askDate('Дата доставки (ГГГГ-ММ-ДД)'),
      status: _askStatus('Статус заказа', _orderStatuses),
      totalPrice: InputHelper.askDouble(
        'Итоговая цена',
        NumberValidators.positive,
      ),
    );
  }

  TestDrive _buildTestDrive({
    required String id,
    required ClientsRepo clientsRepo,
    required CarsRepo carsRepo,
    required ManagersRepo managersRepo,
  }) {
    return TestDrive(
      id: id,
      clientId: _chooseRequiredItem(
        title: 'Выберите клиента',
        items: clientsRepo.getClients(),
      ).id,
      carId: _chooseRequiredItem(
        title: 'Выберите автомобиль',
        items: carsRepo.getCars(),
      ).id,
      managerId: _chooseRequiredItem(
        title: 'Выберите менеджера',
        items: managersRepo.getManagers(),
      ).id,
      testDriveDate: _askDate('Дата тест-драйва (ГГГГ-ММ-ДД)'),
      durationMinutes: InputHelper.askInt(
        'Длительность (минут)',
        NumberValidators.positiveInt,
      ),
      status: _askStatus('Статус тест-драйва', _testDriveStatuses),
    );
  }

  String _askMenuChoice(String title, List<String> options) {
    print('\n=== $title ===');
    for (final option in options) {
      print(option);
    }

    while (true) {
      final choice = _askRequiredString('Выберите пункт');
      final validChoices = options
          .map((option) => option.split('.').first.trim())
          .where((value) => value.isNotEmpty)
          .toSet();

      if (validChoices.contains(choice)) {
        return choice;
      }

      print('Неизвестная команда. Повторите ввод.');
    }
  }

  String _askRequiredString(String prompt) {
    return InputHelper.askString(prompt, TextValidators.trimmedNonEmpty).trim();
  }

  String _nextId(String prefix, Iterable<String> existingIds) {
    var maxNumber = 0;

    for (final id in existingIds) {
      if (!id.startsWith('$prefix-')) {
        continue;
      }

      final numberPart = id.substring(prefix.length + 1);
      final number = int.tryParse(numberPart);
      if (number != null && number > maxNumber) {
        maxNumber = number;
      }
    }

    return '$prefix-${maxNumber + 1}';
  }

  T _chooseRequiredItem<T extends Identity>({
    required String title,
    required List<T> items,
  }) {
    while (true) {
      final item = _chooseItem(title: title, items: items);
      if (item != null) {
        return item;
      }

      if (items.isEmpty) {
        throw StateError('Список пуст.');
      }
    }
  }

  T? _chooseItem<T extends Identity>({
    required String title,
    required List<T> items,
  }) {
    if (items.isEmpty) {
      print('Список пуст.');
      return null;
    }

    print('\n$title:');
    for (var i = 0; i < items.length; i++) {
      print('${i + 1}. ${items[i]}');
    }

    while (true) {
      final input = _askRequiredString('Введите номер или 0 для отмены');
      final number = int.tryParse(input);

      if (number == 0) {
        return null;
      }

      if (number != null && number >= 1 && number <= items.length) {
        return items[number - 1];
      }

      print('Введите номер из списка.');
    }
  }

  String _askStatus(String label, List<String> allowedStatuses) {
    while (true) {
      final value = _askRequiredString(
        '$label (${allowedStatuses.join('/')})',
      ).toLowerCase();
      if (allowedStatuses.contains(value)) {
        return value;
      }
      print('Допустимые значения: ${allowedStatuses.join(', ')}.');
    }
  }

  bool _askYesNo(String prompt) {
    while (true) {
      final value = _askRequiredString('$prompt (y/n)').toLowerCase();
      if (value == 'y' || value == 'yes' || value == 'д' || value == 'да') {
        return true;
      }
      if (value == 'n' || value == 'no' || value == 'н' || value == 'нет') {
        return false;
      }
      print('Введите y/n, да/нет.');
    }
  }

  DateTime _askDate(String prompt) {
    while (true) {
      stdout.write('$prompt: ');
      final input = (stdin.readLineSync() ?? '').trim();
      final date = DateTime.tryParse(input);
      if (date != null) {
        return date;
      }
      print('Неверный формат даты. Используйте ГГГГ-ММ-ДД.');
    }
  }

  void _printSection(String title, List<Object> items) {
    print('\n--- $title ---');
    _printItems(items, emptyMessage: '(пусто)');
  }

  void _printItems(List<Object> items, {required String emptyMessage}) {
    if (items.isEmpty) {
      print(emptyMessage);
      return;
    }

    for (final item in items) {
      print(item);
    }
  }

  void _runSafely(
    void Function() action, {
    required String successMessage,
    required String foreignKeyMessage,
  }) {
    try {
      action();
      print(successMessage);
    } on SqliteException catch (error) {
      if (error.extendedResultCode == 787 ||
          error.message.contains('FOREIGN KEY')) {
        print(foreignKeyMessage);
        return;
      }
      print('Ошибка базы данных: ${error.message}');
    }
  }
}
