import 'package:pokemon_test/widgets/widgets.dart';

class SplitView extends StatelessWidget {
  const SplitView({
    required this.left,
    required this.right,
    this.leftFlex = 1,
    this.rightFlex = 1,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    super.key,
  });
  final Widget left;
  final Widget right;
  final int leftFlex;
  final int rightFlex;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Expanded(
          flex: leftFlex,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 250),
            child: left,
          ),
        ),
        const VerticalDivider(),
        Expanded(
          flex: rightFlex,
          child: right,
        ),
      ],
    );
  }
}
