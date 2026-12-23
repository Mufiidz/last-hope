import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import '../../di/injection.dart';
import '../../model/base_story.dart';
import '../../utils/export_utils.dart';
import '../../widgets/widgets_export.dart';
import '../home/item_story.dart';
import 'cubit/detail_story_cubit.dart';

@RoutePage()
class DetailStoryScreen extends StatefulWidget {
  final String storyId;
  final BaseStory? story;
  const new({@PathParam('id') required this.storyId, super.key, this.story});

  @override
  State<DetailStoryScreen> createState() => _DetailStoryScreenState();
}

class _DetailStoryScreenState extends State<DetailStoryScreen> {
  late final DetailStoryCubit _cubit;
  late final LoadingDialog _loadingDialog;

  @override
  void initState() {
    super.initState();
    _cubit = getIt<DetailStoryCubit>();
    _loadingDialog = getIt<LoadingDialog>();
    _cubit.init(widget.storyId, widget.story);
  }

  @override
  Widget build(BuildContext context) {
    final topOffset = context.mediaQueryPadding.top + kToolbarHeight + 2;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBarWidget(
        centerTitle: true,
        title: 'Ztories',
        leading: IconButtonWidget(
          iconData: Platform.isIOS
              ? Icons.arrow_back_ios_new
              : Icons.arrow_back,
          color: context.colorScheme.primary,
          onPressed: () => context.pop(),
        ),
        marginLeft: 0,
      ),
      body: BlocEffect.all(
        _cubit,
        listenWhen: (previous, current) =>
            previous.isLoading != current.isLoading,
        listener: (context, state) {
          _loadingDialog.show(context, state.isLoading);
        },
        builder: (context, state) => switch (state) {
          DetailStoryState(statusStateScreen: .loading) => const Center(
            child: CircularProgressIndicator.adaptive(),
          ),
          DetailStoryState(statusStateScreen: .failure) => Container(),
          DetailStoryState(story: final story?) => RefreshIndicator.adaptive(
            edgeOffset: topOffset,
            strokeWidth: 3,
            onRefresh: () async => _cubit.getDetailStory(widget.storyId),
            child: SingleChildScrollView(
              // physics: const AlwaysScrollableScrollPhysics(
              //   parent: BouncingScrollPhysics(),
              // ),
              child: Padding(
                padding: EdgeInsets.only(top: topOffset),
                child: ItemStory(story),
              ),
            ),
          ),
          _ => const EmptyWidget(),
        },
      ),
    );
  }
}
