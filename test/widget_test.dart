import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:workshop3_provider_tdd/main.dart';
import 'package:workshop3_provider_tdd/queue_provider.dart';

void main() {
  testWidgets('App starts and displays Local Waiting Room title',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => QueueProvider(),
        child: const WaitingRoomApp(),
      ),
    );

    expect(find.text('Local Waiting Room'), findsOneWidget);
  });
}
