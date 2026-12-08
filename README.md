
# Movies App

##  About The Project

Movies App is a Flutter application that provides movie browsing, search functionality, and genre-based filtering. Users can also view detailed movie information, including ratings, summaries, cast members, and similar movies.

##  Screenshots




<table>
  <tr>
    <td style="text-align: center;">
      <img src="image_app/authentication.jpg" width="1080" alt="Authentication Screen">
      <br>Authentication
    </td>
    <td style="text-align: center;">
      <img src="image_app/home_screen.jpg" width="1080" alt="Home Screen">
      <br>Home Screen
    </td>
    <td style="text-align: center;">
      <img src="image_app/search_screen.jpg" width="1080" alt="Search Screen">
      <br>Search Screen
    </td>
  </tr>
  <tr>
    <td style="text-align: center;">
      <img src="image_app/discover_screen.jpg" width="1080" alt="Discover Screen">
      <br>Discover Screen
    </td>
    <td style="text-align: center;">
      <img src="image_app/profile_screen.jpg" width="1080" alt="Profile Screen">
      <br>Profile Screen
    </td>
    <td style="text-align: center;">
      <img src="image_app/movie_details1.jpg" width="1080" alt="Movie Details 1">
      <br>Movie Details 1
    </td>
  </tr>
  <tr>
    <td style="text-align: center;">
      <img src="image_app/movie_details2.jpg" width="1080" alt="Movie Details 2">
      <br>Movie Details 2
    </td>
    <td style="text-align: center;">
      <img src="image_app/movie_details3.jpg" width="1080" alt="Movie Details 3">
      <br>Movie Details 3
    </td>
    <td style="text-align: center;">
      <img src="image_app/movie_details4.jpg" width="1080" alt="Movie Details 4">
      <br>Movie Details 4
    </td>
  </tr>
</table>




##  Features

- Authentication: User registration and login.

- Movie Search: Search for movies by name.

- Category Filter: Filter movies by genre.

- Movie Discovery: Explore featured and recommended movies.

- Featured Movies Carousel: Display highlighted movies.

- Movie Details: View detailed movie information.

- Wishlist Management: Add and manage favorite movies.

- Profile Management: View and edit user profile.

- Bottom Navigation: Navigate easily between app tabs.

## ️ Technologies & Tools

- Flutter
- Dart
- State Management: Flutter BLoC [BLoC / Cubit]
- Backend: [Firebase / REST API]

## ️ Project Structure

```text
lib/
├── core/
│   ├── configuration/
│   │   ├── gen/
│   │   ├── routes/
│   │   └── theme/
│   ├── models/
│   ├── modules/
│   │   ├── authentication/
│   │   ├── data/
│   │   ├── layout/
│   │   ├── on_boarding/
│   │   ├── splash/
│   │   └── widgets/
│   ├── network/
│   ├── service/
│   └── utils/
├── firebase_options.dart
└── main.dart
```

##  Installation

1. Clone the repository:

```bash
git clone https://github.com/AhmedMahmoud2028/movies_app
```

2. Navigate to the project directory:

```bash
cd movies_app
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

##  Future Improvements

- Movie Streaming: Add the ability to watch and stream movies directly within the app.
- Advanced Search: Allow users to search for movies by actors' names & release year.
- Watch History: Allow users to view their previously watched movies.
- Offline Support: Cache movie data for offline access.

##  Author

Ahmed Mahmoud

- GitHub: https://github.com/AhmedMahmoud2028
- LinkedIn: https://www.linkedin.com/in/ahmed-mahmoud-564337323/
