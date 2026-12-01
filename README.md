# Abinjer — Facebook Replication (Flutter)

## Lab Activity 2: Discussion

Posts. I added 10 posts using the `NewsfeedCard` widget in `newsfeed_screen.dart`. Each post has its own number of likes and its own date. I added an `imagePath` parameter so a post can show a real image (`hasImage: true` with a path), a grey placeholder (`hasImage: true` without a path), or no image at all.

Notifications. I created `notification_widget.dart` for a single notification row and `notification_screen.dart` for the list. The screen uses `List.generate` to create 20 notifications and `ListView.builder` to show them in a scrollable list with a `Divider` between rows.

Other enhancements. The AppBar title changes based on the selected tab (Abinjer, Notifications, Profile). I added a third BottomNavigationBar item (Profile), changed the app name to "Abinjer", and changed the color palette in `constants.dart`.

Challenges.
1. Tapping Notifications did nothing because the `PageView` only had `NewsfeedScreen`. I added `NotificationScreen` and a Profile page to the `PageView` children.
2. Twenty notifications in a `Column` overflowed the screen. I used `ListView.builder` so the list scrolls.
3. Long notification text overflowed the `Row`. I wrapped the text `Column` in `Expanded`.
4. With three nav items, the bar switched to shifting mode and the icons looked wrong. I set `type: BottomNavigationBarType.fixed`.
5. `numOfLikes` could be null and showed the word "null". I gave it a default value of `0`.