import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        width: ScreenUtil().screenWidth,
        child: ListView(
          children: const [

            // NOTIFICATION 1 (asset image)
            notif.CustomInformation(
              name: 'Jm Liwag',
              post: 'New Post',
              description: 'Liked your recent post.',
              imageUrl: 'assets/images/profile.png',
            ),
            Divider(),

            // NOTIFICATION 2 (network image)
            notif.CustomInformation(
              name: 'Cindy Mendoza',
              post: 'New Post',
              description: 'Commented on your post.',
              imageUrl: 'assets/images/cindy.png',
            ),
            Divider(),

            // NOTIFICATION 3 (empty value: shows the fallback person icon)
            notif.CustomInformation(
              name: 'Jade Ashley Bino',
              post: 'Shared Post',
              description: 'Shared your post.',
              imageUrl: 'assets/images/jade.png',
            ),
            Divider(),

            // NOTIFICATION 4
            notif.CustomInformation(
              name: 'Bela Marie Bolano',
              post: 'New Post',
              description: 'Liked your recent photo.',
              imageUrl: 'assets/images/bela.jpeg',
            ),
            Divider(),

            // NOTIFICATION 5
            notif.CustomInformation(
              name: 'Andrew De Leon',
              post: 'New Post',
              description: 'Commented: Feeling blessed too!',
              imageUrl: 'assets/images/karl.png',
            ),
            Divider(),

            // NOTIFICATION 6
            notif.CustomInformation(
              name: 'Butch',
              post: 'New Post',
              description: 'Liked your post.',
              imageUrl: 'assets/images/butch.png',
            ),
            Divider(),

            // NOTIFICATION 7
            notif.CustomInformation(
              name: 'Sophia Abegail Dumlan',
              post: 'Shared Post',
              description: 'Shared your recent post.',
              imageUrl: 'assets/images/avorat.png',
            ),
            Divider(),

            // NOTIFICATION 8
            notif.CustomInformation(
              name: 'Jhedy Mae Razon',
              post: 'New Post',
              description: 'Commented on your photo.',
              imageUrl: 'assets/images/jhedy.png',
            ),
            Divider(),

            // NOTIFICATION 9
            notif.CustomInformation(
              name: 'Shaira Mae Liwag',
              post: 'New Post',
              description: 'Liked your family photo.',
              imageUrl: 'assets/images/shai.png',
            ),
            Divider(),

            // NOTIFICATION 10
            notif.CustomInformation(
              name: 'Jm Liwag',
              post: 'New Post',
              description: 'Commented: Thank you everyone!',
              imageUrl: 'assets/images/profile.png',
            ),
            Divider(),

            // NOTIFICATION 11
            notif.CustomInformation(
              name: 'Cindy Mendoza',
              post: 'New Post',
              description: 'Liked your recent post.',
              imageUrl: 'assets/images/cindy.png',
            ),
            Divider(),

            // NOTIFICATION 12
            notif.CustomInformation(
              name: 'Jade Ashley Bino',
              post: 'New Post',
              description: 'Commented: Cute cat!',
              imageUrl: 'assets/images/jade.png',
            ),
            Divider(),

            // NOTIFICATION 13
            notif.CustomInformation(
              name: 'Bela Marie Bolano',
              post: 'Shared Post',
              description: 'Shared your post with friends.',
              imageUrl: 'assets/images/bela.jpeg',
            ),
            Divider(),

            // NOTIFICATION 14
            notif.CustomInformation(
              name: 'Andrew De Leon',
              post: 'New Post',
              description: 'Liked your recent photo.',
              imageUrl: 'assets/images/karl.png',
            ),
            Divider(),

            // NOTIFICATION 15
            notif.CustomInformation(
              name: 'Butch',
              post: 'New Post',
              description: 'Commented on your post.',
              imageUrl: 'assets/images/butch.png',
            ),
            Divider(),

            // NOTIFICATION 16
            notif.CustomInformation(
              name: 'Sophia Abegail Dumlan',
              post: 'New Post',
              description: 'Liked your recent selfie.',
              imageUrl: 'assets/images/avorat.png',
            ),
            Divider(),

            // NOTIFICATION 17
            notif.CustomInformation(
              name: 'Jhedy Mae Razon',
              post: 'Shared Post',
              description: 'Shared your post.',
              imageUrl: 'assets/images/jhedy.png',
            ),
            Divider(),

            // NOTIFICATION 18
            notif.CustomInformation(
              name: 'Shaira Mae Liwag',
              post: 'New Post',
              description: 'Commented: Love this!',
              imageUrl: 'assets/images/shai.png',
            ),
            Divider(),

            // NOTIFICATION 19
            notif.CustomInformation(
              name: 'Jm Liwag',
              post: 'New Post',
              description: 'Liked your recent update.',
              imageUrl: 'assets/images/profile.png',
            ),
            Divider(),

            // NOTIFICATION 20
            notif.CustomInformation(
              name: 'Cindy Mendoza',
              post: 'New Post',
              description: 'Shared your post with friends.',
              imageUrl: 'assets/images/cindy.png',
            ),
            Divider(),

          ],
        ),
      ),
    );
  }
}