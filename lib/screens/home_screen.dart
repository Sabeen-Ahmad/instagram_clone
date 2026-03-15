import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';
import '../widgets/common/instagram_app_bar.dart';
import '../widgets/stories/stories_tray.dart';
import '../widgets/shimmer/shimmer_post.dart';
import '../widgets/shimmer/shimmer_stories.dart';
import '../widgets/feed/post_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  static const double _triggerThreshold = 900.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<FeedProvider>();
      if (provider.status == FeedStatus.initial) {
        provider.init();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - _triggerThreshold) {
      context.read<FeedProvider>().loadMore();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const InstagramAppBar(),
      body: Consumer<FeedProvider>(
        builder: (ctx, provider, __) {
          if (provider.status == FeedStatus.initial ||
              provider.status == FeedStatus.loading) {
            return _buildShimmerFeed();
          }

          if (provider.status == FeedStatus.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.grey),
                  const SizedBox(height: 8),
                  Text(
                    provider.errorMsg ?? 'Something went wrong.',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => provider.init(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return _buildFeed(provider);
        },
      ),
    );
  }

  Widget _buildShimmerFeed() {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: [
        const ShimmerStories(),
        _divider(),
        const ShimmerPost(),
        const ShimmerPost(),
        const ShimmerPost(),
      ],
    );
  }

  Widget _buildFeed(FeedProvider provider) {
    final posts = provider.posts;

    if (posts.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.black54),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      cacheExtent: 2000,
      itemCount: posts.length + 2,
      itemBuilder: (_, index) {
        if (index == 0) {
          return Column(
            children: [
              StoriesTray(stories: provider.stories),
              _divider(),
            ],
          );
        }

        if (index == posts.length + 1) {
          return provider.isLoadingMore
              ? const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Center(
              child: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.black54,
                ),
              ),
            ),
          )
              : const SizedBox(height: 20);
        }

        return Column(
          children: [
            PostCard(post: posts[index - 1]),
            _divider(),
          ],
        );
      },
    );
  }

  Widget _divider() => const Divider(
    height: 0,
    thickness: 0.4,
    color: Color(0xFFDBDBDB),
  );
}