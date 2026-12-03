import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:material_ui/material_ui.dart';

import '../../di/injection.dart';
import '../../model/story.dart';
import '../../utils/export_utils.dart';
import '../../widgets/widgets_export.dart';
import 'cubit/new_story_cubit.dart';
import 'new_story_field.dart';

class NewStoryContent extends StatefulWidget {
  final String username;
  const NewStoryContent({this.username = kEmptyString, super.key});

  @override
  State<NewStoryContent> createState() => _NewStoryContentState();
}

class _NewStoryContentState extends State<NewStoryContent> {
  final _formKey = GlobalKey<FormBuilderState>();
  int _contentLength = 0;
  late final NewStoryCubit _cubit;
  late final LoadingDialog _loadingDialog;

  @override
  void initState() {
    super.initState();
    _cubit = getIt<NewStoryCubit>();
    _loadingDialog = getIt<LoadingDialog>();
  }

  @override
  Widget build(BuildContext context) {
    return BlocEffect.listener(
      _cubit,
      listenWhen: (previous, current) =>
          previous.statusState != current.statusState,
      listener: (context, state) {
        _loadingDialog.show(context, state.isLoading);
      },
      child: SingleChildScrollView(
        child: Container(
          // height: context.mediaSize.height / 3,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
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
                              autofocus: true,
                              maxLines: null,
                              textCapitalization: TextCapitalization.sentences,
                              keyboardType: TextInputType.twitter,
                              hint: 'Write a story here...',
                              contentPadding: EdgeInsets.zero,
                              onChanged: (value) => setState(() {
                                _contentLength = value?.length ?? 0;
                              }),
                              buildCounter:
                                  (
                                    context, {
                                    required currentLength,
                                    required isFocused,
                                    required maxLength,
                                  }) => switch (currentLength) {
                                    final _
                                        when currentLength >= 450 &&
                                            currentLength <= 500 =>
                                      Text('$currentLength/500'),
                                    final _ when currentLength > 500 => Text(
                                      '$currentLength/500',
                                      style: TextStyle(
                                        color: context.colorScheme.error,
                                      ),
                                    ),
                                    _ => null,
                                  },
                            ),
                          ],
                        ),
                        Row(
                          spacing: 16,
                          children: [
                            GestureDetector(
                              child: const Icon(Icons.image_outlined, size: 32),
                            ),
                            GestureDetector(child: const Icon(Icons.image)),
                            GestureDetector(child: const Icon(Icons.image)),
                            GestureDetector(child: const Icon(Icons.image)),
                            GestureDetector(child: const Icon(Icons.image)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // TODO: Make this appear above keyboard
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Button.adaptive(
                  text: 'Post',
                  width: context.mediaSize.width,
                  isDisabled: _contentLength == 0 || _contentLength > 500,
                  onPressed: _submitStory,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitStory() {
    final FormBuilderState? formKeyState = _formKey.currentState;
    if (formKeyState == null || !formKeyState.saveAndValidate()) return;

    final story = StoryMapper.fromMap(formKeyState.value);
    AppLogger.debug(story);
    // _cubit.submitStory(story);
  }
}
