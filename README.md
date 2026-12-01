# Lab Activity 1: Discussion
I integrated the Image widget into the newsfeed_card.dart
to display a picture in a post. I used Image.asset to load
the image from the assets folder. I also used a condition
to check if the imageAsset is not null. If the post has an
image, it will display the picture. If there is no image,
the picture will not appear. This makes the newsfeed more
flexible because posts can have different content.

# Lab Activity 2: Discussion
For the posts and notifications, I used lists. Each post has its own name, date, text, likes, and image, and the app builds a card for each one. So I only had to add data to make more items. The screen also scrolls now.

For the enhancements, the app bar title changes when I tap a different tab, and I added more buttons to the bottom bar. I also changed the app name to PickUp and the colors to Green and Beige.

One problem I had was a wrong command in the terminal. I typed only the package name, so it did not work. I fixed it by using flutter pub add flutter_screenutil.