BookSwap Mobile App 
A Flutter mobile application for book enthusiasts to swap books with each other. Built with Firebase backend for real-time updates and seamless user experience.

 Features
User Authentication - Secure signup/login with email verification

Book Management - Create, read, update, and delete book listings

Swap System - Request book swaps with other users

Real-time Chat - Communicate with other users after swap acceptance

State Management - Efficient state handling with Provider

Firebase Integration - Cloud Firestore for real-time data sync

 Architecture
text
lib/
├── models/          # Data models (Book, User, Swap, Chat, Message)
├── providers/       # State management (Auth, Book, Swap, Chat providers)
├── services/        # Firebase services (Auth, Firestore)
├── screens/         # UI screens
│   ├── auth/        # Authentication screens
│   ├── main_app/    # Main application screens
│   └── widgets/     # Reusable widgets
└── utils/           # Utilities and constants
 Screens
Authentication - Login and Signup

Browse - Discover available books

My Listings - Manage your book listings

My Swaps - View swap requests and offers

Chats - Message other users

Settings - User profile and app settings

🛠️ Installation & Setup
Prerequisites
Flutter SDK (3.0.0 or higher)

Dart SDK (2.17.0 or higher)

Firebase project

Android Studio/VSCode

Step 1: Clone the Repository
bash
git clone https://github.com/dahamkakooza/bookswap-app.git
cd bookswap-app
Step 2: Install Dependencies
bash
flutter pub get
Step 3: Firebase Setup
Create Firebase Project

Go to Firebase Console

Create a new project named "BookSwap"

Enable Authentication (Email/Password)

Enable Firestore Database

Configure Authentication

Go to Authentication > Sign-in method

Enable "Email/Password" provider

Configure Firestore Database

Create Firestore database in test mode

Collections will be created automatically:

users - User profiles

books - Book listings

swaps - Swap requests

chats - Chat sessions

messages - Chat messages

Add Firebase Configuration

Android: Download google-services.json and place in android/app/

iOS: Download GoogleService-Info.plist and place in ios/Runner/

Web: Add Firebase config to web/index.html

Step 4: Run the Application
bash
# For Android
flutter run

# For iOS
flutter run -d ios

# For web
flutter run -d chrome
 Build for Release
bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
📊 Database Schema
Firestore Collections
Users Collection
javascript
users/{userId}
{
  uid: string,
  email: string,
  displayName: string,
  photoURL: string?,
  createdAt: timestamp,
  updatedAt: timestamp
}
Books Collection
javascript
books/{bookId}
{
  id: string,
  title: string,
  author: string,
  description: string,
  genre: string,
  condition: string,
  imageUrl: string,
  ownerId: string,
  ownerName: string,
  isAvailable: boolean,
  currentSwapId: string?,
  createdAt: timestamp
}
Swaps Collection
javascript
swaps/{swapId}
{
  id: string,
  bookId: string,
  bookTitle: string,
  bookOwnerId: string,
  bookOwnerName: string,
  requesterId: string,
  requesterName: string,
  status: "pending" | "accepted" | "rejected" | "completed",
  createdAt: timestamp,
  updatedAt: timestamp
}
Chats Collection
javascript
chats/{chatId}
{
  id: string,
  participant1: string,
  participant2: string,
  participant1Name: string,
  participant2Name: string,
  swapId: string,
  lastMessage: string?,
  lastMessageTime: timestamp?,
  createdAt: timestamp
}
Messages Collection
javascript
messages/{messageId}
{
  id: string,
  chatId: string,
  senderId: string,
  senderName: string,
  content: string,
  timestamp: timestamp,
  type: "text"
}
 State Management
The app uses Provider for state management with the following providers:

AuthProvider - Handles user authentication state

BookProvider - Manages book listings and operations

SwapProvider - Handles swap requests and state updates

ChatProvider - Manages chat sessions and messages

State Management Flow
text
UI Events → Providers → Services → Firebase → Providers → UI Updates
 Key Features Implementation
Authentication Flow
User signs up with email/password

Email verification sent automatically

Upon verification, user profile created in Firestore

Auth state persisted across app sessions

Book CRUD Operations
Create: Add new book with image upload

Read: Stream books in real-time from Firestore

Update: Modify book details (owner only)

Delete: Remove book listing (owner only)

Swap System
User requests swap on available book

Swap status: Pending → (Accepted/Rejected)

Accepted swaps automatically create chat session

Real-time status updates for both parties

Real-time Chat
Messages stored in Firestore with timestamps

Real-time updates using Firestore streams

Chat sessions linked to specific swaps

 Troubleshooting
Common Issues
Firebase Configuration Errors

Ensure configuration files are in correct directories

Verify package name matches in Firebase console

Authentication Issues

Check if email verification is enabled

Verify Firestore security rules

Build Errors

bash
flutter clean
flutter pub get
flutter run
Firebase Security Rules
javascript
// Firestore Rules
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can only read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Books: owners can manage, anyone can read
    match /books/{bookId} {
      allow read: if request.auth != null;
      allow create, update, delete: if request.auth != null && request.auth.uid == resource.data.ownerId;
    }
    
    // Swaps: participants can read/write
    match /swaps/{swapId} {
      allow read, write: if request.auth != null && 
        (request.auth.uid == resource.data.bookOwnerId || 
         request.auth.uid == resource.data.requesterId);
    }
    
    // Chats: participants can read/write
    match /chats/{chatId} {
      allow read, write: if request.auth != null && 
        (request.auth.uid == resource.data.participant1 || 
         request.auth.uid == resource.data.participant2);
    }
    
    // Messages: chat participants can read/write
    match /messages/{messageId} {
      allow read, write: if request.auth != null && 
        exists(/databases/$(database)/documents/chats/$(resource.data.chatId)) &&
        (request.auth.uid == get(/databases/$(database)/documents/chats/$(resource.data.chatId)).data.participant1 ||
         request.auth.uid == get(/databases/$(database)/documents/chats/$(resource.data.chatId)).data.participant2);
    }
  }
}
 API Reference
Firestore Service Methods
dart
// User Operations
createUser(UserModel user)
getUser(String uid)
updateUser(UserModel user)

// Book Operations
addBook(Book book)
getBooksStream()
getUserBooksStream(String userId)
updateBook(Book book)
deleteBook(String bookId)

// Swap Operations
createSwap(Swap swap)
getSwapsForUser(String userId)
getSwapRequestsForUser(String userId)
updateSwapStatus(String swapId, SwapStatus status)

// Chat Operations
createChat(Chat chat)
getChatBySwap(String swapId)
getUserChats(String userId)
getChatMessages(String chatId)
sendMessage(Message message)
 Contributing
Fork the repository

Create a feature branch: git checkout -b feature/new-feature

Commit changes: git commit -am 'Add new feature'

Push to branch: git push origin feature/new-feature

Submit a pull request

 License
This project is licensed under the MIT License - see the LICENSE file for details.

 Authors
Kakooza Mahad - Initial development

 Acknowledgments
Flutter team for the amazing framework

Firebase team for backend services

Provider package for state management
