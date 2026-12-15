import 'package:petriks_flutter_app/config/bloc/safe_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:petriks_flutter_app/shared/widget/app_snack_bar/app_snack_bar.dart';
import 'package:petriks_flutter_app/shared/constant/const_color.dart';
import 'package:petriks_flutter_app/config/route/app_router.dart';
import 'package:petriks_flutter_app/config/route/app_router.gr.dart';
import 'package:petriks_flutter_app/core/service/demo/demo_api.dart';

// ─── Feed Post Model ──────────────────────────────────────────────────────────
class FeedPost {
  final String userImage;
  final String userName;
  final String timeAgo;
  final String? postImage;
  final String? locationTag;
  final String content;
  final int likes;
  final int comments;
  final String likedByText;

  const FeedPost({
    required this.userImage,
    required this.userName,
    required this.timeAgo,
    this.postImage,
    this.locationTag,
    required this.content,
    required this.likes,
    required this.comments,
    required this.likedByText,
  });
}

// ─── Comment Model ────────────────────────────────────────────────────────────
class CommentModel {
  final String userImage;
  final String userName;
  final String timeAgo;
  final String content;
  final int likes;
  final CommentModel? reply;

  const CommentModel({
    required this.userImage,
    required this.userName,
    required this.timeAgo,
    required this.content,
    required this.likes,
    this.reply,
  });
}

// ─── Feed Controller ──────────────────────────────────────────────────────────
class FeedCubit extends SafeCubit<int> {
  FeedCubit() : super(0) {
    _load();
  }
  void notify() { if (!isClosed) emit(state + 1); }

  // ── Loading state ──
  bool isLoading = true;
  bool isCommentsLoading = false;

  Future<void> _load() async {
    await DemoApi.load(); // TODO(API): fetch feed posts
    if (isClosed) return;
    isLoading = false;
    notify();
  }

  Future<void> _loadComments() async {
    await DemoApi.load(); // TODO(API): fetch comments for post
    if (isClosed) return;
    isCommentsLoading = false;
    notify();
  }

  // ── Create Post ──
  var postController  = '';
  var pickedImagePath = '';
  var isPostLoading = false;

  // ── Comment Screen ──
  var commentInput      = '';
  var isLiked = false;
  var likeCount = 0;
  var isSendingComment = false;

  // ── Comments List ──
  var comments = <CommentModel>[
    const CommentModel(
      userImage: 'assets/images/onboarding2_img.jpg',
      userName: 'Elena Vance',
      timeAgo: '12m',
      content: "I'm just around the corner! Their Ethiopian pour-over is legendary. See you in 5?",
      likes: 14,
      reply: CommentModel(
        userImage: 'assets/images/person1_img.jpg',
        userName: 'Marcus Thorne',
        timeAgo: '8m',
        content: 'Wait for me too! Just finishing up a meeting at the co-working space.',
        likes: 3,
      ),
    ),
    const CommentModel(
      userImage: 'assets/images/hank_out_party_img.jpg',
      userName: 'Elena Vance',
      timeAgo: '12m',
      content: "I'm just around the corner! Their Ethiopian pour-over is legendary. See you in 5?",
      likes: 14,
    ),
    const CommentModel(
      userImage: 'assets/images/onboarding2_img.jpg',
      userName: 'Elena Vance',
      timeAgo: '12m',
      content: "I'm just around the corner! Their Ethiopian pour-over is legendary. See you in 5?",
      likes: 14,
    ),
    const CommentModel(
      userImage: 'assets/images/person1_img.jpg',
      userName: 'Elena Vance',
      timeAgo: '12m',
      content: "I'm just around the corner! Their Ethiopian pour-over is legendary. See you in 5?",
      likes: 14,
    ),
  ];

  // ── Feed Posts ──
  List<FeedPost> posts = [
    const FeedPost(
      userImage: 'assets/images/onboarding2_img.jpg',
      userName: 'Marcus Chen',
      timeAgo: '2h ago',
      postImage: 'assets/images/hank_out_party_img.jpg',
      locationTag: 'North Meadow, Hyde Park',
      content: 'Great coffee and even better conversation at Serpentine today! Sometimes all you need is a change of scenery and good company to spark new ideas.',
      likes: 12,
      comments: 4,
      likedByText: 'Liked by John and 12 others',
    ),
    const FeedPost(
      userImage: 'assets/images/person1_img.jpg',
      userName: 'Marcus Chen',
      timeAgo: '2h ago',
      postImage: 'assets/images/hank_out_park_party_img.jpg',
      locationTag: 'North Meadow, Hyde Park',
      content: 'Great coffee and even better conversation at Serpentine today! Sometimes all you need is a change of scenery and good company to spark new ideas.',
      likes: 12,
      comments: 4,
      likedByText: 'Liked by Jhon and 12 others',
    ),
  ];


  void onLike(FeedPost post) {
    isLiked  = !isLiked;
    likeCount = isLiked ? post.likes + 1 : post.likes;
    notify();
  }

  void onCreatePost() => appRouter.push(CreatePostRoute(cubit: this));
  void onComment(FeedPost post) {
    isCommentsLoading = true;
    notify();
    appRouter.push(CommentRoute(cubit: this));
    _loadComments();
  }

  void onMore(FeedPost post) {
    final ctx = appRouter.navigatorKey.currentContext!;
    showModalBottomSheet(
      context: ctx,
      builder: (_) => _MoreOptionsSheet(),
      backgroundColor: Theme.of(ctx).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
    );
  }


  void onPostPhoto() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.camera);
    if (picked != null) pickedImagePath = picked.path;
    notify();
  }

  void onPickFromGallery() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) pickedImagePath = picked.path;
    notify();
  }

  // Original GetX route '/tag-friends' was never registered, so this stays a no-op.
  void onTagFriends() {}

  // Original GetX route '/feeling' was never registered, so this stays a no-op.
  void onFeeling() {}

  void onSubmitPost() async {
    FocusManager.instance.primaryFocus?.unfocus();
    await Future.microtask(() {});

    if (postController.trim().isEmpty && pickedImagePath.isEmpty) {
      AppSnackBar.message("Please write something or add a photo to post.");
      return;
    }
    try {
      isPostLoading = true;
      notify();
      await DemoApi.call(); // TODO(API): create post (text + image)
      if (isClosed) return;
      postController = '';
      pickedImagePath = '';
      notify();
      FocusManager.instance.primaryFocus?.unfocus();
      appRouter.getBack();
      AppSnackBar.success("Post created successfully. ✅");
    } catch (_) {
    } finally {
      isPostLoading = false;
      notify();
    }
  }


  void onCommentChanged(String value) {
    commentInput = value;
    notify();
  }

  void onSendComment() async {
    if (commentInput.trim().isEmpty) return;
    try {
      isSendingComment = true;
      notify();
      await DemoApi.call(); // TODO(API): send comment
      if (isClosed) return;
      comments.insert(
        0,
        CommentModel(
          userImage: 'assets/images/onboarding2_img.jpg',
          userName: 'You',
          timeAgo: 'just now',
          content: commentInput.trim(),
          likes: 0,
        ),
      );
      commentInput = '';
      notify();
    } catch (_) {
      // TODO
    } finally {
      isSendingComment = false;
      notify();
    }
  }

  void onLikeComment(int index) {
    // TODO: API call + local toggle
  }

  void onReplyComment(int index) {
    // TODO
  }
}

class _MoreOptionsSheet extends StatelessWidget {
  const _MoreOptionsSheet();

  @override
  Widget build(BuildContext context) {
    // TODO
    return Card(color: ConstColor.primaryColor,);
  }
}