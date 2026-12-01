# Attendly - Student Attendance System

A student attendance management system built using React, Vite, and Supabase.

## Features
- Google sign-in
- Student attendance management
- Admin dashboard

## Setup
1. Install dependencies using `npm install`.
2. Create a `.env` file using `.env.example` as a guide.
3. Add your Supabase configuration to `.env`.
4. Start the development server using `npm run dev`.

## Academic setup: classes, sections, and teacher assignments

The admin dashboard now supports:
- Adding multiple class sections (for example, E1 CSE - A, B, and C).
- Creating subjects for a class section.
- Assigning a teacher to a subject.
- Assigning at most one subject to each teacher.

### Database migration (required once)

1. Open your Supabase project and go to **SQL Editor**.
2. Open `supabase/migrations/20261201_one_subject_per_teacher.sql` from this repository.
3. Run the duplicate-assignment query at the top first. If it returns any rows, unassign the extra subject rows for those teachers before continuing.
4. Run the unique-index statement at the bottom. This makes the one-subject-per-teacher rule apply in the database as well as the website.

Do not skip the database migration: the website's teacher assignment controls depend on this database rule.

### Admin workflow

1. Sign in with the admin Google account.
2. Open **Subjects & classes**.
3. Add each class/year and section separately (for example, E1 CSE / A, then E1 CSE / B).
4. In **Manage users**, change a staff account's role to **Teacher**. This creates its teacher record.
5. Return to **Subjects & classes**, create a subject for the correct section, and choose the teacher. Each teacher can be selected for only one subject.
