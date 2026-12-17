import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_text_multi.dart';

class PronounLine extends StatelessWidget {
  final PronounEnum pronoun;
  final NTextMulti text;

  const PronounLine({
    Key? key,
    required this.pronoun,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final labelText = N.getPronounLabel(pronoun, context);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
            child: Container(
              height: 30,
              decoration: BoxDecoration(
                border: Border(
                    right: BorderSide(
                  width: 2,
                  color: Theme.of(context).colorScheme.outline,
                )),
              ),
              width: 80,
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Wrap(children: [Text(labelText)]),
                ),
              ),
            ),
          ),
          Wrap(children: [text])
        ],
      ),
    );
  }
}
