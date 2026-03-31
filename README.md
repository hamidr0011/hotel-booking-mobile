# Hotel Mobile - Full-Stack Hotel Booking Viewer

A full-stack mobile application that displays hotel room booking records from a centralized MySQL database through a RESTful API, rendered on a cross-platform React Native frontend built with Expo.

---

## Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Database Schema](#database-schema)
- [API Reference](#api-reference)
- [Prerequisites](#prerequisites)
- [Installation and Setup](#installation-and-setup)
- [Running the Application](#running-the-application)
- [Key Implementation Details](#key-implementation-details)
- [Author](#author)

---

## Overview

Hotel Mobile is a client-server application designed to demonstrate end-to-end mobile development using a Node.js REST API backend and a React Native mobile frontend. The application retrieves hotel booking information stored in a MySQL database and presents it in a clean, card-based interface on a mobile device or emulator. The frontend intelligently auto-detects the backend host address using Expo's runtime configuration, eliminating the need for manual IP configuration when running on a physical device over a local network.

---

## Architecture

```
+-------------------+        HTTP GET /bookings        +-------------------+
|                   | --------------------------------> |                   |
|  React Native     |                                  |  Express.js API   |
|  Mobile Client    | <-------------------------------- |  (Node.js)        |
|  (Expo)           |        JSON Response              |  Port 3005        |
|                   |                                  |                   |
+-------------------+                                  +--------+----------+
                                                                |
                                                                | mysql2
                                                                |
                                                       +--------+----------+
                                                       |                   |
                                                       |  MySQL Database   |
                                                       |  hotel_db         |
                                                       |                   |
                                                       +-------------------+
```

Both the backend server and the mobile client must be connected to the same local Wi-Fi network. The frontend uses Expo's `Constants.expoConfig.hostUri` to dynamically resolve the backend IP address at runtime.

---

## Technology Stack

### Backend
| Technology | Version | Purpose |
|---|---|---|
| Node.js | >= 18.x | Runtime environment |
| Express.js | ^5.2.1 | HTTP server and routing |
| mysql2 | ^3.20.0 | MySQL database driver |
| cors | ^2.8.6 | Cross-Origin Resource Sharing middleware |

### Frontend
| Technology | Version | Purpose |
|---|---|---|
| React Native | 0.81.5 | Cross-platform mobile UI framework |
| Expo SDK | ^54.0.0 | Development toolchain and runtime |
| React | 19.1.0 | UI component library |
| expo-status-bar | ~3.0.9 | Status bar configuration |
| expo-constants | - | Runtime host URI detection |

### Database
| Technology | Purpose |
|---|---|
| MySQL | Relational database for booking records |

---

## Project Structure

```
5_hotel/
├── server.js               # Express REST API server
├── database.sql            # MySQL schema and seed data
├── package.json            # Backend Node.js dependencies
├── .gitignore
└── mobile/                 # Expo React Native application
    ├── App.js              # Root application component
    ├── app.json            # Expo application configuration
    ├── babel.config.js     # Babel transpiler configuration
    └── package.json        # Frontend dependencies
```

---

## Database Schema

The application uses a single MySQL database named `hotel_db` containing one table.

**Database:** `hotel_db`

**Table:** `bookings`

| Column | Type | Constraints | Description |
|---|---|---|---|
| `id` | INT | PRIMARY KEY, AUTO_INCREMENT | Unique booking identifier |
| `guest_name` | VARCHAR(255) | - | Full name of the guest |
| `room_no` | VARCHAR(50) | - | Room number assigned to the guest |
| `check_in` | VARCHAR(100) | - | Check-in date for the booking |

**Seed Data:**

The `database.sql` script includes three sample records for immediate testing:

| id | guest_name | room_no | check_in |
|---|---|---|---|
| 1 | Hamid Saleem | 101 | 2026-03-31 |
| 2 | Babar | 102 | 2026-04-01 |
| 3 | Sabeel | 103 | 2026-04-02 |

---

## API Reference

**Base URL:** `http://<your-local-ip>:3005`

---

### GET /bookings

Retrieves all booking records from the database.

**Request**

```
GET /bookings
```

**Success Response**

- **Code:** `200 OK`
- **Content-Type:** `application/json`

```json
[
  {
    "id": 1,
    "guest_name": "Hamid Saleem",
    "room_no": "101",
    "check_in": "2026-03-31"
  },
  {
    "id": 2,
    "guest_name": "Babar",
    "room_no": "102",
    "check_in": "2026-04-01"
  }
]
```

**Error Response**

- **Code:** `500 Internal Server Error`

```json
{
  "error": "<database error message>"
}
```

---

## Prerequisites

Ensure the following software is installed on your development machine before proceeding.

- **Node.js** v18 or higher - [nodejs.org](https://nodejs.org)
- **MySQL Server** v8.0 or higher - [mysql.com](https://www.mysql.com)
- **Expo CLI** - Install globally via `npm install -g expo-cli`
- **Expo Go** mobile application installed on a physical Android or iOS device (optional, for physical device testing)

---

## Installation and Setup

### Step 1: Clone the Repository

```bash
git clone https://github.com/hamidr0011/hotel-booking-mobile
cd 5_hotel
```

### Step 2: Configure the Database

Open your MySQL client (MySQL Workbench, DBeaver, or the CLI) and execute the SQL script to create the database, table, and seed data.

```bash
mysql -u root -p < database.sql
```

This creates the `hotel_db` database and populates the `bookings` table with three sample records.

### Step 3: Install Backend Dependencies

From the project root directory:

```bash
npm install
```

### Step 4: Install Frontend Dependencies

Navigate into the mobile directory and install its dependencies:

```bash
cd mobile
npm install
```

---

## Running the Application

### Start the Backend Server

From the project root (`5_hotel/`):

```bash
node server.js
```

Expected output:

```
Connected to MySQL: hotel_db
Server running on port 3005
```

The API will be accessible at `http://localhost:3005`.

### Start the Mobile Frontend

Open a new terminal, navigate to the `mobile/` directory, and start the Expo development server:

```bash
cd mobile
npx expo start
```

- **Physical Device:** Scan the QR code displayed in the terminal using the Expo Go app. Ensure your phone and laptop are connected to the same Wi-Fi network.
- **Android Emulator:** Press `a` in the terminal after the Expo dev server starts.
- **iOS Simulator:** Press `i` in the terminal (macOS only).

The app will automatically detect the backend server's IP address using Expo's runtime host URI and fetch booking records on launch.

---

## Key Implementation Details

**Automatic Host Detection**

The mobile client avoids hardcoded IP addresses by extracting the host from Expo's runtime configuration at startup. The `getAutoBaseUrl` function reads `Constants.expoConfig.hostUri`, strips the port, and constructs the backend URL dynamically. This makes the application portable across different network environments without code changes.

```javascript
function getAutoBaseUrl(port) {
  const hostUri =
    Constants.expoConfig?.hostUri ||
    Constants.manifest2?.extra?.expoGo?.debuggerHost ||
    Constants.manifest?.debuggerHost ||
    '';
  const host = String(hostUri).split(':')[0];
  if (!host) return '';
  return `http://${host}:${port}`;
}
```

**Dynamic Record Rendering**

The `RowCard` component uses `Object.entries()` to iterate over all fields of a booking record, meaning the UI automatically adapts if new columns are added to the database schema without requiring any frontend code changes.

**CORS Configuration**

The backend applies the `cors` middleware globally, allowing the React Native client to make cross-origin requests to the Express server without encountering blocked request errors.

---

## Author

**Hamid Saleem**
Mobile Application Development - University Assignment
