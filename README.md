# Lumbleau ASP Display Changes

Display updates for the student exam, Continuing Education, and audio pages.
Queries, stored procedures, exam rules, and link destinations are unchanged.
Full details and a testing checklist are in `docs/ASP_Display_Changes_for_Kent.pdf`.

| ASP file | Page students see | What changed | Starting copy |
|---|---|---|---|
| `onlineexams.asp` | Take Examinations for Course Credit | Back button, amber notice box with headings, exam title headings, Start Exam / Disabled / Completed buttons, Course Materials cards | Master from Dec 9, 2026 |
| `continuingeducationcourses.asp` | Continuing Education Courses | Textbook, Audio, and Final Exam buttons, salmon Disabled status, divider lines only, larger course titles, phone layout, 4 small bug fixes | Copy from Oct 20, 2026 |
| `soundcloud.asp` | Audio Materials player | New player with skip, speed, volume, and resume where you left off; Back button; title fix for CE audio; old jQuery removed | Master from Dec 9, 2026 |
| `soundcloudcollege.asp` | College audio chapter list | Chapter list as a card with play buttons and "Resume" tags, Back button, phone layout | Master from Dec 9, 2026 |
| `soundcloudxref.asp` | None (redirect only) | Redirect now URL-encodes the course and file name | Master from Dec 9, 2026 |

## Notes

- `continuingeducationcourses.asp` was built from the October 20 copy. If the live file changed since then, re-apply the changes to the newer copy.
- Audio progress is saved per browser (localStorage plus a 1-year cookie), not per student account.
- All pages include their own CSS and inline SVG icons; no new libraries or image files are needed.

## Uploading to GitHub

1. Create a repository (or open the existing one) on github.com.
2. Click **Add file > Upload files**.
3. Drag in the contents of this folder (the five `.asp` files, `README.md`, and the `docs` folder).
4. Add a commit message such as "Display updates for exam, CE, and audio pages" and click **Commit changes**.

To deploy, copy the five `.asp` files to the site root alongside the existing `Includes/` folder, then clear the browser cache before testing.
