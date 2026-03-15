import 'package:flutter/foundation.dart';
import '../models/post_model.dart';
import '../models/story_model.dart';
import '../services/post_repository.dart';

enum FeedStatus { initial, loading, loaded, loadingMore, error }

class FeedProvider extends ChangeNotifier {
  final PostRepository _repo;

  FeedProvider(this._repo);

  // ─── State ────────────────────────────────────────────────────────────────

  List<PostModel> _posts = [];
  List<StoryModel> _stories = [];
  FeedStatus _status = FeedStatus.initial;
  int _page = 1;
  bool _hasMore = true;
  String? _errorMsg;

  // ─── Getters ──────────────────────────────────────────────────────────────

  List<PostModel> get posts => _posts;
  List<StoryModel> get stories => _stories;
  FeedStatus get status => _status;
  bool get isLoadingMore => _status == FeedStatus.loadingMore;
  bool get hasMore => _hasMore;
  String? get errorMsg => _errorMsg;

  // ─── Actions ──────────────────────────────────────────────────────────────

  /// Called once on app start. Loads first page + stories in parallel.
  Future<void> init() async {
    _status = FeedStatus.loading;
    notifyListeners();

    try {
      final results = await Future.wait([
        _repo.fetchPosts(page: 1),
        _repo.fetchStories(),
      ]);
      _posts = List<PostModel>.from(results[0] as List);
      _stories = List<StoryModel>.from(results[1] as List);
      _page = 1;
      _status = FeedStatus.loaded;
    } catch (e) {
      _errorMsg = e.toString();
      _status = FeedStatus.error;
    }

    notifyListeners();
  }

  /// Append next page. Guard prevents double-firing from scroll listener.
  Future<void> loadMore() async {
    if (_status == FeedStatus.loadingMore || !_hasMore) return;

    _status = FeedStatus.loadingMore;
    notifyListeners();

    try {
      final next = await _repo.fetchPosts(page: _page + 1);
      if (next.isEmpty) {
        _hasMore = false;
      } else {
        _posts = [..._posts, ...next];
        _page++;
      }
    } catch (_) {
      // Silently revert – don't break existing feed on a pagination error.
    }

    _status = FeedStatus.loaded;
    notifyListeners();
  }

  void toggleLike(String postId) {
    final idx = _posts.indexWhere((p) => p.id == postId);
    if (idx == -1) return;
    _posts[idx] = _posts[idx].copyWith(isLiked: !_posts[idx].isLiked);
    notifyListeners();
  }

  void toggleSave(String postId) {
    final idx = _posts.indexWhere((p) => p.id == postId);
    if (idx == -1) return;
    _posts[idx] = _posts[idx].copyWith(isSaved: !_posts[idx].isSaved);
    notifyListeners();
  }
}
