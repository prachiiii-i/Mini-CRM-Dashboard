# Mini CRM Dashboard

SHL Tech Internship, Task 1
Made by: Prachi Chaudhary
Live link: https://prachiiii-i.github.io/Mini-CRM-Dashboard/

## What this is
A small website to keep track of leads (people who enquire about a business). You can add a lead, edit it, delete it, search by name or email, filter by status, and change a lead's status. The top of the page shows the total number of leads and how many are new, contacted and converted.

## Technologies I used
- HTML, CSS and JavaScript for the website
- Supabase for the database and the API, so leads are saved and stay after a refresh
- GitHub and GitHub Pages to store the code and host the live link

## How to set it up
1. Make a free project on Supabase.
2. Open the SQL Editor and run `supabase-setup.sql`. It creates the leads table and gives the website permission to use it.
3. Copy the Project URL and the anon public key from the API settings.
4. Paste them into the first two lines of the script in `index.html`.
5. Open `index.html` in a browser, or host it with GitHub Pages.

## How it works
When the page opens, it asks Supabase for all the leads. When I add, edit, delete or change a status, the page sends that to Supabase and then loads the list again, so the screen always matches the database. Search and filter work on the list that is already loaded. The form checks the fields before saving, for example the email has to look like an email.
I used Claude to guide me through this task and to help write the code. I did the setup and testing myself: creating the Supabase project and table, connecting the website, trying it out, uploading it to GitHub and turning on GitHub Pages.

## Challenges I faced
- I was new to databases and APIs, so understanding how the page, the API and the database connect took time.
- After connecting, adding a lead showed "permission denied for table leads". The table existed but the website did not have permission to use it. I fixed it by running two permission lines in the Supabase SQL Editor, and I added them to the SQL file.
- Finding my way around Supabase, GitHub and GitHub Pages for the first time.

## Limits
There is no login, so anyone with the link can see and change the leads. This is only a demo.
