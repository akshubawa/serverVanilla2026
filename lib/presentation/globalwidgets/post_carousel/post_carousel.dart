import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/l10n/l1On.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/featured_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/featured_widget.dart';

class FeaturedCarousel extends StatefulWidget {
  final List<PostModel> posts;
  final String myUserDataId;
  final String otherUserDataId;
  final String userProfile;
  final String imageLink;
  final String otherUserName;

  const FeaturedCarousel({
    required this.posts,
    required this.myUserDataId,
    required this.otherUserDataId,
    required this.userProfile,
    required this.imageLink,
    required this.otherUserName,
    super.key,
  });

  @override
  _FeaturedCarouselState createState() => _FeaturedCarouselState();
}

class _FeaturedCarouselState extends State<FeaturedCarousel> {
  int _currentIndex = 0;
  bool _isPaused = false; // Track if carousel should pause

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      height: 200,
      child: CarouselSlider.builder(
        itemCount: widget.posts.length + 1,
        itemBuilder: (context, index, realIndex) {
          return MouseRegion(
            onEnter: (_) => setState(() => _isPaused = true), // Pause on hover
            onExit: (_) =>
                setState(() => _isPaused = false), // Resume when hover exits
            child: _buildCarouselItem(index),
          );
        },
        options: CarouselOptions(
          height: 350,
          autoPlay: !_isPaused, // Auto-play only if not paused
          autoPlayInterval: Duration(seconds: 3),
          enlargeCenterPage: true,
          viewportFraction: 0.85,
          onPageChanged: (index, reason) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
    );
  }

  Widget _buildCarouselItem(int index) {
    if (index == 0) {
      return Container(
        width: 300,
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: widget.imageLink.isEmpty
              ? const LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [Color(0xfff9ecf9), Color(0xfffaefdc)],
                )
              : null,
          image: widget.imageLink.isNotEmpty
              ? DecorationImage(
                  image: NetworkImage(widget.imageLink),
                  fit: BoxFit.fitHeight,
                )
              : null,
        ),
      );
    } else {
      final post = widget.posts[index - 1];
      return Featured(
        userName: widget.otherUserName,
        userProfile: widget.userProfile,
        imageUrl: post.imageUrl,
        isVideo: post.isVideo,
        text: getLocalizedPageName(context, post.text),
        videoUrl: post.videoUrl,
        position: index - 1,
        myUserDataId: widget.myUserDataId,
        otherUserDataId: widget.otherUserDataId,
        // onFocusChange: (isFocused) => setState(() => _isPaused = isFocused), // Pause if typing
      );
    }
  }
}
