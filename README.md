## Lab Activity 4A: Discussion

I added `detail_screen.dart` and made posts and notifications clickable.

Clickable PostCard. I wrapped the card content in an `InkWell`. On tap it uses `Navigator.push` with `MaterialPageRoute` to open `DetailScreen`, and passes the post's name, profile picture, content, date, likes and image through the constructor.

Notification image. `CustomInfo` shows the image (asset or network) if there is one, and a person icon if the image is empty. It also has an `onTap`, so a notification opens the same detail screen.

Like button on DetailScreen. `DetailScreen` is a `StatefulWidget` that keeps the like count in a variable (`_likes`) starting from the post's number of likes. Each tap on Like calls `setState(() => _likes++)`, so the number goes up on screen.

Challenges.
1. The detail screen needs the post's data. I passed the values through the constructor instead of rebuilding the post.
2. The like count has to change on screen, so `DetailScreen` had to be stateful.
3. The `InkWell` splash didn't show on the notification list. I wrapped the list in `Material` instead of a plain `Container`.