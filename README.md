# BIM 493 - Mobile Programming I | Assignment #3: Real-Time Messaging Application

## Student Information
* **Full Name:** Yağız ÖZEN
* **Student ID:** 10310467844



## Overview
A real-time messaging application built with Flutter and Firebase Cloud Firestore, extending the 
`Week08_CommentList.txt` comment list interface so that multiple users can exchange messages over the internet with live synchronization.

### Core Functionality
* Real-time message creation and synchronization via Cloud Firestore (`comments` collection).
* Server-side timestamping (`FieldValue.serverTimestamp()`) with descending query ordering and `reverse: true` list rendering to display the newest messages at the bottom.
* Input validation preventing empty or whitespace-only messages.
* Persistent message history loaded automatically across app restarts.

---

## Flutter Environment
    Flutter 3.47.6 • channel stable
    Tools • Dart 3.13.5 • DevTools 2.60.0

## Known Limitations
* Uses Cloud Firestore in test/open mode without user authentication, so all connected clients share a single global message stream without sender identities.
* Requires active internet connectivity; messages sent offline rely on Firestore's local cache until connectivity resumes.


## Screenshots

1. **Sending a Message (Device 1):** `![Device 1](screenshots/send.png)`
2. **Real-Time Sync Confirmation (Devices 1&2):** `![Devices 1&2](screenshots/sync.png)`
3. **Firebase Console Database View (Database):** `![Database](database.png)`