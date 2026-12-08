import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:material_ui/material_ui.dart';

import '../../di/injection.dart';
import '../../model/picked_file_item.dart';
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

        if (state.isSuccess) {
          context.pop(true);
        }

        if (state.isError && state.message != null) {
          AppLogger.error(state.message);
          _showDialogError(context, state.message);
          // context.pop(false);
          // context.showSnackBar(
          //   SnackBarWidget.byState(
          //     context,
          //     message: state.message.orEmpty(),
          //     state: .error,
          //   ),
          // );
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                spacing: 8,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        AvatarWidget(),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 3.0),
                                child: Text(
                                  'widget.username',
                                  style: context.textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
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
                                    textCapitalization:
                                        TextCapitalization.sentences,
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
                                        }) {
                                          if (currentLength > 500) {
                                            return Text(
                                              '$currentLength/500',
                                              style: TextStyle(
                                                color:
                                                    context.colorScheme.error,
                                              ),
                                            );
                                          }
                                          if (currentLength >= 450) {
                                            return Text('$currentLength/500');
                                          }
                                          return null;
                                        },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  BlocSelector<
                    NewStoryCubit,
                    NewStoryState,
                    List<PickedFileItem>
                  >(
                    bloc: _cubit,
                    selector: (state) => state.pickedFiles,
                    builder: (context, state) {
                      final pickedFiles = state.map((e) => e.path).toList();
                      return CaroselImages(pickedFiles, height: 200);
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 64, right: 16),
                    child: Row(
                      spacing: 16,
                      children: [
                        GestureDetector(
                          onTap: _cubit.pickImage,
                          child: const Icon(Icons.image_outlined, size: 32),
                        ),
                        // ikon lain
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Button.adaptive(
                text: 'Post',
                width: context.mediaSize.width,
                isDisabled: _contentLength == 0 || _contentLength > 500,
                onPressed: _submitStory,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _submitStory() {
    final FormBuilderState? formKeyState = _formKey.currentState;
    if (formKeyState == null || !formKeyState.saveAndValidate()) return;

    final story = StoryMapper.fromMap(formKeyState.value);
    AppLogger.debug(story);
    _cubit.submitStory(story);
  }

  void _showDialogError(BuildContext context, String? message) {
    if (message == null || message.isBlank()) return;

    showAdaptiveDialog(
      context: context,
      builder: (context) => AlertDialog.adaptive(
        title: const Text('Error Post'),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => context.pop(), child: const Text('OK.')),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _cubit.close();
    AppLogger.info('New Story Screen disposed');
    super.dispose();
  }
}
