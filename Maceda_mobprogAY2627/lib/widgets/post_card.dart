import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_button.dart';
import 'custom_info.dart';
import 'custom_text.dart';
import 'image_utils.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageUrl,
    this.profileImageUrl = PROFILE_FALLBACK_IMAGE,
    this.lightStyle = false,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? profileImageUrl;
  final bool lightStyle;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    final cardTextColor = widget.lightStyle
        ? FB_PROFILE_TEXT
        : FB_LIGHT_PRIMARY;
    final mutedColor = widget.lightStyle ? FB_PROFILE_MUTED : FB_LIGHT_PRIMARY;
    final accentColor = widget.lightStyle ? FB_PROFILE_ACTION : FB_PRIMARY;
    final likeIconColor = _isLiked || widget.lightStyle
        ? accentColor
        : mutedColor;
    final postImageUrl = widget.imageUrl?.trim();
    final showPostImage =
        widget.hasImage || (postImageUrl != null && postImageUrl.isNotEmpty);

    return Card(
      color: widget.lightStyle ? FB_PROFILE_CARD : FB_SURFACE,
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomInfo(
                    userName: widget.userName,
                    date: widget.date,
                    profileImageUrl: widget.profileImageUrl,
                    lightStyle: widget.lightStyle,
                  ),
                ),
                Icon(Icons.more_horiz, color: cardTextColor),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            CustomText(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(12),
              color: cardTextColor,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            if (showPostImage)
              AspectRatio(
                aspectRatio: 1,
                child: Image(
                  image: imageProviderFor(
                    postImageUrl,
                    fallbackAsset: POST_FALLBACK_IMAGE,
                  ),
                  fit: BoxFit.cover,
                ),
              )
            else
              SizedBox(height: ScreenUtil().setHeight(1)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButton(
                  icon: Icons.thumb_up,
                  buttonName: widget.numOfLikes.toString(),
                  buttonType: 'text',
                  fontColor: widget.lightStyle ? accentColor : mutedColor,
                  iconColor: likeIconColor,
                  onPressed: () {
                    setState(() {
                      _isLiked = !_isLiked;
                    });
                  },
                ),
                CustomButton(
                  icon: Icons.comment,
                  buttonName: 'Comment',
                  buttonType: 'text',
                  fontColor: widget.lightStyle ? accentColor : mutedColor,
                  onPressed: () {},
                ),
                CustomButton(
                  icon: Icons.redo,
                  buttonName: 'Share',
                  buttonType: 'text',
                  fontColor: widget.lightStyle ? accentColor : mutedColor,
                  onPressed: () {},
                ),
              ],
            ),
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: imageProviderFor(widget.profileImageUrl),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setSp(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    decoration: BoxDecoration(
                      color: widget.lightStyle
                          ? FB_PROFILE_INPUT
                          : FB_BACKGROUND,
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: mutedColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: widget.lightStyle ? FB_PROFILE_TEXT : FB_LIGHT_PRIMARY,
            ),
          ],
        ),
      ),
    );
  }
}
