import 'package:dart_application_8_04_05_26/src/data/database.dart';
import 'package:dart_application_8_04_05_26/src/data/repo/clients_repo.dart';
import 'package:dart_application_8_04_05_26/src/domain/models/client.dart';
import 'package:test/test.dart';

void main() {
  test('ClientsRepo CRUD on in-memory SQLite', () {
    final database = SalonDatabase(':memory:');
    final repo = ClientsRepo(database.db);

    const client = Client(
      id: 'c1',
      name: 'Иван',
      surname: 'Петров',
      phoneNumber: '89001234567',
    );

    repo.insertClient(client);
    expect(repo.getClients(), hasLength(1));
    expect(repo.getClientById('c1')?.name, 'Иван');

    const updated = Client(
      id: 'c1',
      name: 'Илья',
      surname: 'Петров',
      phoneNumber: '89001234567',
    );
    repo.updateClient(updated);
    expect(repo.getClientById('c1')?.name, 'Илья');

    repo.deleteClient('c1');
    expect(repo.getClients(), isEmpty);

    database.close();
  });
}
