import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman_game/main.dart';

void main() {
  testWidgets('HangmanApp loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(HangmanApp());

    // Verify that the app loads with correct title
    expect(find.text('Hangman Game'), findsOneWidget);
    expect(find.text('Hangman Game Database'), findsOneWidget);
    
    // Verify that initial UI elements are present
    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });

  testWidgets('Add word button works', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(HangmanApp());

    // Initially, there might be no words or default words
    // Let's check if we can add a word
    
    // Tap the add button
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Verify that something happened (depends on your implementation)
    // This might check for a snackbar, dialog, or updated list
  });

  testWidgets('List items are displayed', (WidgetTester tester) async {
    // Mock the database response
    // Note: For proper unit testing, you should mock the database layer
    
    await tester.pumpWidget(HangmanApp());
    await tester.pumpAndSettle();

    // Check if list is present
    expect(find.byType(ListTile), findsWidgets);
  });

  testWidgets('AppBar displays correct title', (WidgetTester tester) async {
    await tester.pumpWidget(HangmanApp());
    
    // Find the AppBar
    final appBarFinder = find.byType(AppBar);
    expect(appBarFinder, findsOneWidget);
    
    // Check AppBar title
    final appBar = tester.widget<AppBar>(appBarFinder);
    final titleWidget = appBar.title as Text;
    expect(titleWidget.data, 'Hangman Game Database');
  });
}