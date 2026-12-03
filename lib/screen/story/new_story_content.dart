import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:material_ui/material_ui.dart';

import '../../utils/export_utils.dart';
import '../../widgets/widgets_export.dart';
import 'new_story_field.dart';

class NewStoryContent extends StatefulWidget {
  final String username;
  const NewStoryContent({this.username = kEmptyString, super.key});

  @override
  State<NewStoryContent> createState() => _NewStoryContentState();
}

class _NewStoryContentState extends State<NewStoryContent> {
  final _formKey = GlobalKey<FormBuilderState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.mediaSize.height / 2,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          AvatarWidget(),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'widget.username',
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                FormWidget(
                  _formKey,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFieldWidget(
                      NewStoryField.content,
                      maxLength: 500,
                      autofocus: true,
                      maxLines: null,
                      textCapitalization: TextCapitalization.sentences,
                      keyboardType: TextInputType.twitter,
                      hint: 'Write a story here...',
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                ),
                const Space.vertical(16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
