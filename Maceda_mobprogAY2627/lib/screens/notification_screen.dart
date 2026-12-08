import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';
import '../widgets/image_utils.dart';

const _notificationImageSources = [
  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
  'assets/assets/images/ProfileImage.jpg',
  '',
];

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FB_BACKGROUND,
      width: ScreenUtil().screenWidth,
      child: ListView.builder(
        itemCount: 21,
        itemBuilder: (context, index) {
          if (index == 20) {
            return const Divider();
          }

          return _NotificationTile(
            name: 'Test',
            post: 'Post',
            description: 'Description',
            profileImageUrl:
                _notificationImageSources[index %
                    _notificationImageSources.length],
          );
        },
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.name,
    required this.post,
    required this.description,
    required this.profileImageUrl,
  });

  final String name;
  final String post;
  final String description;
  final String profileImageUrl;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(25),
            backgroundImage: imageProviderFor(profileImageUrl),
          ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: FB_LIGHT_PRIMARY,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: FB_LIGHT_PRIMARY,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: FB_LIGHT_PRIMARY,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: FB_LIGHT_PRIMARY),
        ],
      ),
    );
  }
}
