import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';
import 'image_utils.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.userName,
    required this.date,
    this.profileImageUrl = PROFILE_FALLBACK_IMAGE,
    this.lightStyle = false,
  });

  final String userName;
  final String date;
  final String? profileImageUrl;
  final bool lightStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(backgroundImage: imageProviderFor(profileImageUrl)),
        SizedBox(width: ScreenUtil().setWidth(10)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: userName,
                fontSize: ScreenUtil().setSp(15),
                color: lightStyle ? FB_PROFILE_TEXT : FB_LIGHT_PRIMARY,
                fontWeight: FontWeight.bold,
              ),
              Row(
                children: [
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(12),
                    color: lightStyle ? FB_PROFILE_MUTED : FB_LIGHT_PRIMARY,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(3)),
                  Icon(
                    Icons.public,
                    color: lightStyle ? FB_PROFILE_MUTED : FB_LIGHT_PRIMARY,
                    size: ScreenUtil().setSp(15),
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

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Icon? icon;

  @override
  Widget build(BuildContext context) {
    final image = imageUrl?.trim();

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(10)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (image != null && image.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
              child: SizedBox(
                width: ScreenUtil().setWidth(50),
                height: ScreenUtil().setWidth(50),
                child: Image(image: imageProviderFor(image), fit: BoxFit.cover),
              ),
            )
          else
            SizedBox(
              width: ScreenUtil().setWidth(50),
              height: ScreenUtil().setWidth(50),
              child: Center(child: icon ?? const Icon(Icons.info_outline)),
            ),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: ScreenUtil().setSp(16),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  post,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: ScreenUtil().setSp(14),
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: ScreenUtil().setSp(12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
