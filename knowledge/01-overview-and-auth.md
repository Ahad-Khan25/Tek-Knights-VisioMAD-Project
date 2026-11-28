# Overview, Roles, and Authentication Guide

## Campus Navigator Overview and Multi-University Access
Campus Navigator is a unified role-based mobile application designed to help university students, faculty, and visitors locate academic rooms, examination halls, teachers' offices, labs, and campus facilities, and navigate to them with turn-by-turn map guidance. The platform supports **multi-university tenant isolation**: every university campus has its own dedicated Sections, Locations, Routes, and Support Inbox. An Administrator assigned to one university can manage only their own university's map data and student threads, ensuring complete isolation between institutions. Both the **Admin** and **User** roles share a single Material 3 design system and consistent terminology (**Section**, **Location**, **Route**, **Waypoint**, **Starting point**, **Destination**, **Navigate**, **Ask Navigator**, **Messages**, and **Contact Admin**).

## Signing Up, Signing In, and Google OAuth
Users and administrators can authenticate using three convenient methods on the Auth screen:
1. **Email and Password Sign Up**: Enter your full name, university selection, email address, and a password of at least 6 characters. A database trigger automatically creates your profile and assigns your role (`admin` if your email is on your university's `admin_allowlist`, otherwise `user`).
2. **Continue with Google**: Tap **Continue with Google** to sign in via Supabase OAuth (`io.supabase.campusnav://login-callback/`). On first login, the app automatically retries profile loading while the database trigger provisions your account.
3. **Continue as Visitor**: Visitors can browse campus Sections, search Locations, view details, run map Navigation (including Simulation mode), and ask questions in **Ask Navigator** without creating an account. To send live **Messages** to an Admin, sign in with a registered account.

## Resetting Your Password and Session Persistence
If you forget your password, tap **Forgot Password / Reset Password** on the login screen and enter your registered email address. Supabase sends a password recovery link that redirects back into the app. Your login session and cached campus data persist across app restarts, so reopening Campus Navigator even without an internet connection loads your campus Sections and Locations immediately.
