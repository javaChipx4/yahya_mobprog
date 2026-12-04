## Lab Activity 3: Discussion

I added `profile_screen.dart` and `custom_button.dart`, renamed `newsfeed_card.dart` to `post_card.dart` and `notification_widget.dart` to `custom_info.dart`, and updated all the imports.

Profile screen. It has a cover photo, a profile picture, my name, the number of followers and following, and Follow and Message buttons made with `CustomButton`. Below that, a `TabBar` with `TabBarView` switches between Posts, About and Photos. I used `NestedScrollView` so the header scrolls away together with the tab content.

- Posts tab: reuses `PostCard` to show wall posts.
- About tab: a list of rows about me (school, interests, location).
- Photos tab: a `GridView.builder` with 3 columns.

Asset and network images. I made a `loadImage()` helper in `constants.dart`. If the path starts with `http` it uses `Image.network`, otherwise `Image.asset`. If the value is empty or the image fails to load, it shows `avatar.jpg` instead. `PostCard`, `CustomInfo` and the profile screen all use it.

Challenges.

1. A `TabBarView` inside a normal scroll view has no height. `NestedScrollView` fixes this.
2. A network image that fails to load shows a red error. I added `errorBuilder` to fall back to the asset image.
3. After renaming the files, old imports broke. I updated them in every screen.
