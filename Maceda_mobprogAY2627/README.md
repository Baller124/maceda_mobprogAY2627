# maceda_mobprogAY2627
# Maceda, Monthly A
# INF241
# LabAct2A

# Discussion LabAct0: In making this activity i had trouble pushing the file because it keeps getting pushed in the branch tab in github instead of the main so i first pulled it and then after pushed it that fixed the problem though it kept the branch variable but its fixed.

# Disccusion LabAct1:In newsfeed_card.dart, I made the post image optional using the hasImage boolean. When a card is created, I can set hasImage to true to display the owl picture using Flutter’s Image widget. When it’s false, the image area is skipped, so text only posts still look clean. also registered the image in pubspec.yaml so Flutter can load it as an asset.

# Discussion LabAct2: In notification.dart, I created a reusable template for a single notification row that displays a person icon on the left, the name, post, and description stacked in the middle, and a three-dots icon on the right, while in notification_screen.dart I placed multiple instances of that widget inside a ListView so they stack vertically and scroll smoothly on the screen without repeating the layout code.

# Discussion LabAct3: The Profile tab in the bottom navigation was connected to the ProfileScreen, replacing the placeholder so the profile page appears when the tab is selected. The profile was customized with the name Maceda Monthly and follower/following counts of 100M and 200M. The profile app bar title and colors were adjusted to match the reference, and the reusable PostCard was used for profile posts as well as News Feed posts. The About tab presents profile details, and photos are displayed in a GridView on the Photos tab.

The main challenge was supporting network images, local asset images, and blank image values in both posts and notifications without causing missing-image errors. A shared image helper was added to select the correct image provider and use a fallback asset for empty values. Optional light styling was added to reusable post and profile info widgets so the profile matches the light design while the News Feed keeps its original dark appearance.
A new Flutter project.
