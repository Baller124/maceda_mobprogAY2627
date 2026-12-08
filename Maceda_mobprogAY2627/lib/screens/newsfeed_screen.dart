import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Maceda, Monthly',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
          profileImageUrl: 'assets/assets/images/ProfileImage.jpg',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Pov:Katabi mo sa exam be like',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
          imageUrl: 'https://picsum.photos/id/237/600/400',
          profileImageUrl: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Pov:Katabi mo sa exam be like',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
          imageUrl: 'assets/assets/images/owl.jpg',
          profileImageUrl: '',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Pov:Katabi mo sa exam be like',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Pov:Katabi mo sa exam be like',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Pov:Katabi mo sa exam be like',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Pov:Katabi mo sa exam be like',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Pov:Katabi mo sa exam be like',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Pov:Katabi mo sa exam be like',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Pov:Katabi mo sa exam be like',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Pov:Katabi mo sa exam be like',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
        ),
      ],
    );
  }
}
