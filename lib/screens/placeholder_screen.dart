import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

// ─── Search Screen ────────────────────────────────────────────────────────────

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  bool _focused = false;
  int _selectedCategory = 0;

  final List<String> _categories = [
    'For You', 'Travel', 'Food', 'Fashion',
    'Sports', 'Music', 'Art', 'Nature',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 12,
        title: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFF0F0F0),
            borderRadius: BorderRadius.circular(14),
          ),
          child: TextField(
            controller: _controller,
            onTap: () => setState(() => _focused = true),
            onEditingComplete: () {
              setState(() => _focused = false);
              FocusScope.of(context).unfocus();
            },
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
              prefixIcon:
              Icon(Icons.search_rounded, color: Colors.grey[500], size: 20),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
        actions: [
          if (_focused)
            TextButton(
              onPressed: () {
                _controller.clear();
                FocusScope.of(context).unfocus();
                setState(() => _focused = false);
              },
              child: const Text('Cancel',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w500)),
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Column(
            children: [
              Container(height: 0.5, color: const Color(0xFFE0E0E0)),
              SizedBox(
                height: 46,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: _categories.length,
                  itemBuilder: (_, i) {
                    final active = i == _selectedCategory;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCategory = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: active ? Colors.black : const Color(0xFFF0F0F0),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            _categories[i],
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: active ? Colors.white : Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(2),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,
          childAspectRatio: 1,
        ),
        itemCount: 30,
        itemBuilder: (_, i) {
          // Every 7th item is double-height (like real Instagram explore)
          final seed = 'explore_${_selectedCategory * 30 + i}';
          return CachedNetworkImage(
            imageUrl: 'https://picsum.photos/seed/$seed/400/400',
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(color: Colors.grey[100]),
            errorWidget: (_, __, ___) => Container(color: Colors.grey[100]),
          );
        },
      ),
    );
  }
}

// ─── Add Post Screen ──────────────────────────────────────────────────────────

class AddPostScreen extends StatelessWidget {
  const AddPostScreen({super.key});

  static const List<Map<String, dynamic>> _options = [
    {
      'icon': Icons.grid_on_rounded,
      'label': 'Post',
      'sub': 'Share a photo or video to your feed',
      'color': Color(0xFF3797EF),
      'bg': Color(0xFFEAF4FE),
    },
    {
      'icon': Icons.auto_awesome,
      'label': 'Story',
      'sub': 'Disappears after 24 hours',
      'color': Color(0xFFE1306C),
      'bg': Color(0xFFFEEAF1),
    },
    {
      'icon': Icons.play_circle_fill_rounded,
      'label': 'Reel',
      'sub': 'Create a short entertaining video',
      'color': Color(0xFF8A3AB9),
      'bg': Color(0xFFF3EAFD),
    },
    {
      'icon': Icons.stream_rounded,
      'label': 'Live',
      'sub': 'Go live and connect in real time',
      'color': Color(0xFFE67E22),
      'bg': Color(0xFFFEF4EA),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text('Create',
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontSize: 17)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(height: 0.5, color: const Color(0xFFE0E0E0)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Recent media preview strip ────────────────────────
            const SizedBox(height: 4),
            const Text('Recent',
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.black)),
            const SizedBox(height: 12),
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 8,
                itemBuilder: (_, i) => Container(
                  width: 80,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[200],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(
                      imageUrl:
                      'https://picsum.photos/seed/recent_$i/200/200',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),
            const Text('Choose format',
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.black)),
            const SizedBox(height: 12),

            // ── 2x2 format cards ──────────────────────────────────
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: _options
                  .map((o) => _FormatCard(
                icon: o['icon'] as IconData,
                label: o['label'] as String,
                sub: o['sub'] as String,
                color: o['color'] as Color,
                bg: o['bg'] as Color,
              ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sub;
  final Color color;
  final Color bg;

  const _FormatCard({
    required this.icon,
    required this.label,
    required this.sub,
    required this.color,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14)),
                    const SizedBox(height: 2),
                    Text(sub,
                        style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[500],
                            height: 1.3),
                        maxLines: 2),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Reels Screen — 3 scrollable pages ───────────────────────────────────────

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});
  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static final List<Map<String, dynamic>> _reels = [
    {
      'seed': 'reel_a',
      'user': 'natgeo',
      'avatar': 'u1',
      'caption': 'Golden hour magic 🌅 #nature #travel #reels',
      'audio': 'Original Audio · natgeo',
      'likes': '124K',
      'comments': '892',
    },
    {
      'seed': 'reel_b',
      'user': 'nasa',
      'avatar': 'u2',
      'caption': 'Stars never stop shining ✨ #space #science #cosmos',
      'audio': 'Cosmic Waves · NASA Sounds',
      'likes': '312K',
      'comments': '4.1K',
    },
    {
      'seed': 'reel_c',
      'user': 'therock',
      'avatar': 'u5',
      'caption': 'Rise & grind 💪 No days off. #gym #motivation #fitness',
      'audio': 'Eye of the Tiger · Survivor',
      'likes': '987K',
      'comments': '21K',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleSpacing: 16,
        title: const Text('Reels',
            style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined,
                color: Colors.white, size: 28),
            onPressed: () {},
          ),
        ],
      ),
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        onPageChanged: (i) => setState(() => _currentPage = i),
        itemCount: _reels.length,
        itemBuilder: (_, i) => _ReelPage(reel: _reels[i]),
      ),
    );
  }
}

class _ReelPage extends StatelessWidget {
  final Map<String, dynamic> reel;
  const _ReelPage({required this.reel});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // ── Background image ─────────────────────────────────────
        CachedNetworkImage(
          imageUrl:
          'https://picsum.photos/seed/${reel['seed']}/600/1100',
          fit: BoxFit.cover,
          placeholder: (_, __) => Container(color: Colors.black),
        ),

        // ── Gradient overlays ─────────────────────────────────────
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.black38, Colors.transparent, Colors.black87],
              stops: [0.0, 0.4, 1.0],
            ),
          ),
        ),

        // ── Right actions ─────────────────────────────────────────
        Positioned(
          right: 12,
          bottom: 110,
          child: Column(
            children: [
              _ActionButton(
                icon: Icons.favorite_border_rounded,
                label: reel['likes'] as String,
              ),
              const SizedBox(height: 20),
              _ActionButton(
                icon: Icons.chat_bubble_outline_rounded,
                label: reel['comments'] as String,
              ),
              const SizedBox(height: 20),
              _ActionButton(
                icon: Icons.send_outlined,
                label: 'Share',
              ),
              const SizedBox(height: 20),
              _ActionButton(
                icon: Icons.more_horiz_rounded,
                label: '',
              ),
            ],
          ),
        ),

        // ── Bottom info ───────────────────────────────────────────
        Positioned(
          left: 16,
          right: 72,
          bottom: 36,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User row
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Colors.white, width: 1.5),
                    ),
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl:
                        'https://picsum.photos/seed/${reel['avatar']}/150/150',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    reel['user'] as String,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: Colors.white, width: 1.2),
                    ),
                    child: const Text('Follow',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Caption
              Text(
                reel['caption'] as String,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    height: 1.4),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),

              // Audio
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: Colors.white24,
                    ),
                    child: const Icon(Icons.music_note_rounded,
                        color: Colors.white, size: 14),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      reel['audio'] as String,
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white12,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          if (label.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(label,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600)),
          ],
        ],
      ),
    );
  }
}

// ─── Profile Screen ───────────────────────────────────────────────────────────

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 16,
        title: const Text('your_username',
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontSize: 17)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined,
                color: Colors.black, size: 28),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.menu_rounded,
                color: Colors.black, size: 28),
            onPressed: () {},
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(height: 0.5, color: const Color(0xFFE0E0E0)),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // ── Profile header ───────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Gradient ring avatar
                      Container(
                        width: 90,
                        height: 90,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFFf09433),
                              Color(0xFFdc2743),
                              Color(0xFFbc1888),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        padding: const EdgeInsets.all(2.5),
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          padding: const EdgeInsets.all(2),
                          child: ClipOval(
                            child: CachedNetworkImage(
                              imageUrl:
                              'https://picsum.photos/seed/myself/300/300',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceAround,
                          children: const [
                            _StatColumn(count: '42', label: 'Posts'),
                            _StatColumn(count: '1.2K', label: 'Followers'),
                            _StatColumn(count: '380', label: 'Following'),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),
                  const Text('Your Name',
                      style: TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 14.5)),
                  const SizedBox(height: 3),
                  Text(
                    'Flutter developer 📱\nBuilding pixel-perfect UIs ✨',
                    style: TextStyle(fontSize: 13, color: Colors.grey[800], height: 1.4),
                  ),
                  const SizedBox(height: 3),
                  const Text('🔗 github.com/you',
                      style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF3797EF),
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 14),

                  // ── Highlight stories row ─────────────────────
                  SizedBox(
                    height: 86,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (_, i) {
                        final labels = [
                          'Travel', 'Food', 'Work', 'Gym', 'Friends'
                        ];
                        return Column(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              margin: const EdgeInsets.only(right: 12),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: const Color(0xFFDBDBDB),
                                    width: 1.5),
                              ),
                              child: ClipOval(
                                child: CachedNetworkImage(
                                  imageUrl:
                                  'https://picsum.photos/seed/hl_$i/150/150',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              labels[i],
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.black87),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ── Buttons ───────────────────────────────────
                  Row(
                    children: [
                      Expanded(child: _ProfileButton(label: 'Edit profile')),
                      const SizedBox(width: 8),
                      Expanded(child: _ProfileButton(label: 'Share profile')),
                      const SizedBox(width: 8),
                      _ProfileButton(label: '', icon: Icons.person_add_outlined),
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),

          // ── Tab bar ─────────────────────────────────────────────
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarDelegate(),
          ),

          // ── Photo grid ───────────────────────────────────────────
          SliverGrid(
            delegate: SliverChildBuilderDelegate(
                  (_, i) => CachedNetworkImage(
                imageUrl:
                'https://picsum.photos/seed/profile_$i/400/400',
                fit: BoxFit.cover,
                placeholder: (_, __) =>
                    Container(color: Colors.grey[100]),
              ),
              childCount: 21,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
              childAspectRatio: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 44;
  @override
  double get maxExtent => 44;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Container(height: 0.5, color: const Color(0xFFE0E0E0)),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Icon(Icons.grid_on_rounded,
                      size: 24, color: Colors.black),
                ),
                Expanded(
                  child: Icon(Icons.play_circle_outline_rounded,
                      size: 24, color: Colors.grey[400]),
                ),
                Expanded(
                  child: Icon(Icons.person_pin_outlined,
                      size: 24, color: Colors.grey[400]),
                ),
              ],
            ),
          ),
          Container(height: 0.5, color: const Color(0xFFE0E0E0)),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate old) => false;
}

class _StatColumn extends StatelessWidget {
  final String count;
  final String label;
  const _StatColumn({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(count,
            style: const TextStyle(
                fontWeight: FontWeight.w700, fontSize: 17)),
        const SizedBox(height: 2),
        Text(label,
            style: TextStyle(fontSize: 13, color: Colors.grey[700])),
      ],
    );
  }
}

class _ProfileButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  const _ProfileButton({required this.label, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: icon != null
            ? Icon(icon, size: 18, color: Colors.black)
            : Text(label,
            style: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w600)),
      ),
    );
  }
}