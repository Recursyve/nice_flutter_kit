import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:material_ui/material_ui.dart" as mui;
import "package:nice_flutter_kit/nice_flutter_kit.dart";
import "package:nice_flutter_kit/src/onboarding/introduction/material-ui-button-style.adapter.dart";

void main() {
  group("NiceMaterialUiButtonStyleAdapter", () {
    test("converts a Flutter ButtonStyle to a material_ui ButtonStyle", () {
      const padding = EdgeInsets.all(12);
      final style = const ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(Colors.red),
        padding: WidgetStatePropertyAll(padding),
        visualDensity: VisualDensity.compact,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        iconAlignment: IconAlignment.end,
        splashFactory: NoSplash.splashFactory,
        animationDuration: Duration(milliseconds: 100),
      ).toMaterialUi();

      expect(style.backgroundColor?.resolve({}), Colors.red);
      expect(style.padding?.resolve({}), padding);
      expect(style.visualDensity, mui.VisualDensity.compact);
      expect(style.tapTargetSize, mui.MaterialTapTargetSize.shrinkWrap);
      expect(style.iconAlignment, mui.IconAlignment.end);
      expect(style.splashFactory, same(mui.NoSplash.splashFactory));
      expect(style.animationDuration, const Duration(milliseconds: 100));
    });

    test("keeps unset fields null", () {
      final style = const ButtonStyle().toMaterialUi();

      expect(style.visualDensity, isNull);
      expect(style.tapTargetSize, isNull);
      expect(style.splashFactory, isNull);
    });
  });

  testWidgets("NiceOnboardingIntroductionSequence works in a flutter/material app", (tester) async {
    var finished = 0;
    await tester.pumpWidget(
      _sequence(
        onNext: () => finished++,
        footerConfig: NiceOnboardingIntroductionSequenceFooterConfig(
          buttonStyle: TextButton.styleFrom(visualDensity: VisualDensity.compact),
          nextButtonStyle: const ButtonStyle(foregroundColor: WidgetStatePropertyAll(Colors.green)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text("Page 1"), findsOneWidget);

    await tester.tap(find.text("Next"));
    await tester.pumpAndSettle();
    expect(find.text("Page 2"), findsOneWidget);

    await tester.tap(find.text("Done"));
    await tester.pumpAndSettle();
    expect(finished, 1);
  });

  testWidgets("NiceOnboardingIntroductionSequence uses the app's theme", (tester) async {
    final theme = ThemeData(fontFamily: "AppFont", colorScheme: ColorScheme.fromSeed(seedColor: Colors.green));
    await tester.pumpWidget(_sequence(theme: theme));
    await tester.pumpAndSettle();

    for (final text in ["Title 1", "Page 1", "Skip", "Next"]) {
      expect(_renderedStyle(tester, text)?.fontFamily, "AppFont", reason: text);
    }
    expect(_renderedStyle(tester, "Page 1")?.color, theme.colorScheme.onSurface);
  });

  testWidgets("NiceOnboardingIntroductionSequence applies the app's TextButtonTheme", (tester) async {
    tester.view.physicalSize = const Size(402 * 3, 874 * 3);
    tester.view.devicePixelRatio = 3;
    tester.view.padding = const FakeViewPadding(bottom: 34 * 3);
    addTearDown(tester.view.reset);

    const buttonTextStyle = TextStyle(fontSize: 15, letterSpacing: 0.3);
    final theme = ThemeData(
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, 48),
          maximumSize: const Size(double.infinity, 48),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 32),
          textStyle: buttonTextStyle,
        ),
      ),
    );
    await tester.pumpWidget(
      _sequence(
        theme: theme,
        footerConfig: NiceOnboardingIntroductionSequenceFooterConfig(
          dotsFlex: 2,
          buttonStyle: TextButton.styleFrom(padding: EdgeInsets.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Reference values measured with introduction_screen 4 (built on flutter/material).
    final skipButton = find.ancestor(of: find.text("Skip"), matching: find.byType(mui.TextButton));
    expect(tester.getRect(skipButton), const Rect.fromLTRB(16, 810, 108.5, 858));
    expect(tester.getRect(find.text("Skip")), rectMoreOrLessEquals(const Rect.fromLTRB(29.7, 826, 94.8, 842), epsilon: 0.1));
    expect(_renderedStyle(tester, "Skip")?.letterSpacing, buttonTextStyle.letterSpacing);
  });
}

Widget _sequence({ThemeData? theme, VoidCallback? onNext, NiceOnboardingIntroductionSequenceFooterConfig? footerConfig}) {
  return MaterialApp(
    theme: theme,
    home: Scaffold(
      body: NiceOnboardingIntroductionSequence(
        onNext: onNext ?? () {},
        sequenceConfiguration: NiceOnboardingIntroductionSequenceConfiguration(
          skip: "Skip",
          next: "Next",
          done: "Done",
          footerConfig: footerConfig ?? const NiceOnboardingIntroductionSequenceFooterConfig(),
          configurations: const [
            NiceOnboardingIntroductionConfiguration(
              title: Text("Title 1"),
              imageUrl: "",
              imageWidget: SizedBox(),
              paragraph: "Page 1",
            ),
            NiceOnboardingIntroductionConfiguration(
              title: Text("Title 2"),
              imageUrl: "",
              imageWidget: SizedBox(),
              paragraph: "Page 2",
            ),
          ],
        ),
      ),
    ),
  );
}

TextStyle? _renderedStyle(WidgetTester tester, String text) {
  final richText = tester.widget<RichText>(
    find.descendant(of: find.text(text), matching: find.byType(RichText)).first,
  );
  return richText.text.style;
}
