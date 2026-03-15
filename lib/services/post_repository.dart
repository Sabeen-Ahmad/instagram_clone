import '../models/post_model.dart';
import '../models/story_model.dart';
import '../models/user_model.dart';

class PostRepository {
  static const int _pageSize = 10;

  // ─── Public API ──────────────────────────────────────────────────────────

  Future<List<PostModel>> fetchPosts({int page = 1}) async {
    await Future.delayed(const Duration(milliseconds: 1500));
    final startIdx = (page - 1) * _pageSize;
    return List.generate(_pageSize, (i) => _buildPost(startIdx + i));
  }

  Future<List<StoryModel>> fetchStories() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _buildStories();
  }

  // ─── Builders ────────────────────────────────────────────────────────────

  PostModel _buildPost(int idx) {
    final user = _mockUsers[idx % _mockUsers.length];
    final isCarousel = idx % 3 == 0; // every 3rd post gets a carousel

    return PostModel(
      id: 'post_$idx',
      user: user,
      mediaUrls: isCarousel
          ? [
        'https://picsum.photos/seed/${idx * 7}/800/800',
        'https://picsum.photos/seed/${idx * 7 + 1}/800/800',
        'https://picsum.photos/seed/${idx * 7 + 2}/800/800',
      ]
          : ['https://picsum.photos/seed/${idx * 7}/800/800'],
      caption: _captions[idx % _captions.length],
      likeCount: 1000 + (idx * 137 % 49000),
      commentCount: 50 + (idx * 23 % 950),
      timeAgo: _timeLabels[idx % _timeLabels.length],
      location: idx % 4 == 0 ? _locations[idx % _locations.length] : null,
    );
  }

  List<StoryModel> _buildStories() {
    return [
      const StoryModel(
        id: 'story_own',
        user: UserModel(
          id: 'me',
          username: 'Your Story',
          avatarUrl: 'https://picsum.photos/seed/myself/150/150',
        ),
        isOwn: true,
      ),
      ...List.generate(
        10,
            (i) => StoryModel(
          id: 'story_$i',
          user: _mockUsers[i % _mockUsers.length],
          isSeen: i >= 7,
        ),
      ),
    ];
  }

  // ─── Mock data ───────────────────────────────────────────────────────────

  static const List<UserModel> _mockUsers = [
    UserModel(id: 'u1', username: 'natgeo', avatarUrl: 'https://picsum.photos/seed/u1/150/150', isVerified: true),
    UserModel(id: 'u2', username: 'nasa', avatarUrl: 'https://picsum.photos/seed/u2/150/150', isVerified: true),
    UserModel(id: 'u3', username: 'cristiano', avatarUrl: 'https://picsum.photos/seed/u3/150/150', isVerified: true),
    UserModel(id: 'u4', username: 'kyliejenner', avatarUrl: 'https://picsum.photos/seed/u4/150/150', isVerified: true),
    UserModel(id: 'u5', username: 'therock', avatarUrl: 'https://picsum.photos/seed/u5/150/150'),
    UserModel(id: 'u6', username: 'arianagrande', avatarUrl: 'https://picsum.photos/seed/u6/150/150', isVerified: true),
    UserModel(id: 'u7', username: 'selenagomez', avatarUrl: 'https://picsum.photos/seed/u7/150/150', isVerified: true),
    UserModel(id: 'u8', username: 'leomessi', avatarUrl: 'blob:https://www.pinterest.com/f83b3a39-84df-4f5f-a7bf-6c1b5063e6d6', isVerified: true),
  ];

  static const List<String> _captions = [
    'Golden hour never disappoints 🌅 #travel #photography',
    'Living my best life one adventure at a time 🌊 #explore',
    'Coffee first, everything else second ☕ #morning #vibes',
    'The mountains are calling and I must go 🏔️ #hiking #nature',
    'City lights and late nights 🌃 #urban #cityscape',
    'Good vibes only ✨ #positivity #lifestyle',
    'Chasing sunsets around the world 🌍 #sunset #wanderlust',
    'Every day is a new beginning 🌱 #motivation #mindset',
    'Some days you just need a good adventure 🚵',
    'Here for the views, staying for the food 🍜',
  ];

  static const List<String> _timeLabels = [
    '2 minutes ago',
    '15 minutes ago',
    '1 hour ago',
    '3 hours ago',
    '5 hours ago',
    '1 day ago',
    '2 days ago',
  ];

  static const List<String> _locations = [
    'New York, USA',
    'Paris, France',
    'Tokyo, Japan',
    'Bali, Indonesia',
    'London, UK',
    'Dubai, UAE',
  ];
}
