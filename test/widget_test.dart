import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/main.dart';

void main() {
  testWidgets('Recipe Explorer app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeExplorerApp());
    expect(find.text('TasteTrail 🍽️'), findsOneWidget);
  });
}
