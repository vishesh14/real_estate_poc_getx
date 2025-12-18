# Real Estate POC – Flutter App

This project is a Proof of Concept (POC) demonstrating a real-time synchronized experience between **Android devices** and **Samsung Tizen TVs**. The application uses **Supabase** for backend data fetching and supports **bi-directional real-time control** across devices.

---

## 🚀 Overview

This POC contains two applications:

1. **Android App (APK)** – Main controller application.
2. **Samsung Tizen TV App (TPK)** – Display application.

Both apps work together to showcase:

* Real-time property listing display
* Data fetching through Supabase API
* Real-time synchronization between mobile and TV
* Text input sync from Android to TV (search bar)
* Remote navigation and action control on TV via Android

---

## 📱 Android App (APK)

The Android app allows users to:

* View property listings
* Search properties (text instantly syncs to TV)
* Navigate through items
* Control TV UI in real-time
* Mirror certain actions to the TV

### Installation

1. Transfer the APK to your Android device.
2. Enable **Install from Unknown Sources**.
3. Install and open the app.

---

## 📺 Tizen TV App (TPK)

The Tizen TV app:

* Displays property listings
* Reacts instantly to Android commands
* Mirrors search bar input from Android
* Shows synced navigation events

### Installation

1. Enable **Developer Mode** on Samsung TV.
2. Install the `.tpk` file using **Tizen Studio**.
3. Launch the app from TV Apps.

---

## 🔄 Real-Time Synchronization

The core of this POC is the **real-time communication layer** using Supabase.

You can test the following:

* Selecting a property on Android → instantly updates on TV
* Navigating through categories on Android → reflected on TV
* **Entering text in Android search bar → same text appears on TV in real-time**
* Mobile controlling TV UI (remote navigation)

---

## 🛠 Tech Stack

* **Flutter** (Android & Tizen UI)
* **Supabase** (Database + Real-time channels)
* **Dart** (Logic & cross-platform code)
* **WebSockets** or **Supabase Realtime** for messaging
* **Tizen Studio** for packaging TV app

---

## 📂 Project Structure

```
lib/
 ├── main.dart
 ├── home_page.dart
 ├── detail_page.dart
 ├── property.dart
 ├── realtime_sync.dart
 └── widgets/
```

---

## 🧪 Testing Instructions

### 1. Test on Android

* Install APK
* Browse property list
* Enter text in search bar → confirm it syncs to TV

### 2. Test on Samsung TV

* Install TPK via Tizen Studio
* Open app
* Validate data and UI rendering

### 3. Test Sync Between Devices

* Connect both devices to **same Wi-Fi**
* Perform actions on mobile
* Confirm instant response on TV

---

## 📄 Notes

* This is a POC build; UI/UX will be refined in production
* Logs may be required during testing; use Debug mode if needed

---

## 📩 Support

For troubleshooting or test assistance, contact the developer team.

---

**End of README**
