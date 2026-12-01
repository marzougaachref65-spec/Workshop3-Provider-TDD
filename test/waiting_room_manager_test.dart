import 'package:flutter_test/flutter_test.dart';
import 'package:workshop3_provider_tdd/queue_provider.dart';

void main() {
  test('should remove the first client when nextClient() is called', () {
    // ARRANGE
    final manager = QueueProvider();
    manager.addClient('Client A');
    manager.addClient('Client B');

    // ACT
    manager.nextClient();

    // ASSERT
    expect(manager.clients.length, 1);
    expect(manager.clients.first, 'Client B');
  });
}
