import 'package:flutter/material.dart';
import 'package:yahya_mobprog/widgets/post_card.dart';
import 'package:yahya_mobprog/constants.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Steve Rogers',
          profileImage: 'assets/images/steve rogers.jpg',
          postContent: 'How could you do this to me? I trusted you, Tony. #AvengersAssemble',
          date: '1 mins ago',
          numOfLikes: 1500000,
        ),
        PostCard(
          userName: 'Tony Stark',
          profileImage: 'assets/images/tony stark.jpg',
          postContent: 'ORE WA DOOM DA. #DOOMSDAY IS HERE #DECEMBER 17, 2026',
          date: 'Dec 17, 2026',
          numOfLikes: 3000,
          hasImage: true,
          imagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'Natasha Romanoff',
          profileImage: 'assets/images/nat.jpg',
          postContent: 'Training day. Nobody keeps up.',
          date: '25 mins ago',
          numOfLikes: 48200,
          hasImage: true,
          imagePath: 'assets/images/nat.jpg',
        ),
        PostCard(
          userName: 'Bruce Banner',
          profileImage: 'assets/images/bruce.jpg',
          postContent: 'Lab results are in. Staying calm. Mostly.',
          date: '2 hrs ago',
          numOfLikes: 870,
        ),
        PostCard(
          userName: 'Thor Odinson',
          profileImage: 'assets/images/thor.jpg',
          postContent: 'Another! *throws coffee mug*',
          date: '5 hrs ago',
          numOfLikes: 255000,
          hasImage: true,
          imagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'Peter Parker',
          profileImage: 'assets/images/pete.jpg',
          postContent: 'Finished my finals AND saved Queens today.',
          date: '9 hrs ago',
          numOfLikes: 12,
          hasImage: true,
          imagePath: 'assets/images/iron_man.jpg',
        ),
        PostCard(
          userName: 'Wanda Maximoff',
          profileImage: 'assets/images/wanda.jpg',
          postContent: 'Rewatching old sitcoms this weekend.',
          date: 'Yesterday',
          numOfLikes: 67400,
        ),
        PostCard(
          userName: 'Clint Barton',
          profileImage: 'assets/images/clint.jpg',
          postContent: 'Farm life update: the tractor finally works.',
          date: 'Nov 29, 2026',
          numOfLikes: 430,
          hasImage: true,
          imagePath: 'https://picsum.photos/id/1025/600/300', // network image
        ),
        PostCard(
          userName: 'Sam Wilson',
          profileImage: 'assets/images/sam.jpg',
          postContent: 'On your left.',
          date: 'Nov 27, 2026',
          numOfLikes: 98100,
        ),
        PostCard(
          userName: 'Carol Danvers',
          profileImage: 'assets/images/carol.jpg',
          postContent: 'Back on Earth for a bit. Who wants lunch?',
          date: 'Nov 20, 2026',
          numOfLikes: 5,
        ),
      ],
    );
  }
}
