# Mini CRM Dashboard

**SHL Tech Internship - Task 1**
Built by: [Prachi Chaudhary]
Live link: [https://github.com/prachiiii-i/Mini-CRM-Dashboard/edit/main/README.md]

A simple website to keep track of business enquiries (called **leads**). You can add, edit, delete, search and filter leads, and see how many are new or converted into customers. Everything is saved in a database, so nothing disappears when the page is refreshed.

## Features

- **Dashboard overview:** total leads, new leads, contacted leads, and converted leads.
- **Manage leads:** add a lead, edit its details, or delete it. Each lead has a name, email, phone number, business name, and status.
- **Search and filter:** search by name or email, filter by status (New, Contacted, Converted), and change a lead's status from a dropdown.
- **Database:** leads are stored in a Supabase (PostgreSQL) database, and the page talks to it through Supabase's API to add, fetch, update and delete leads.
- **User experience:** clean responsive design (works on mobile and desktop), a loading message while data loads, a friendly message when there are no leads, clear error messages, and form validation (for example, checking that the email is valid).

## Technologies used (and why)

- **HTML, CSS and JavaScript:** simple and easy to understand, with no extra tools needed. HTML is the structure, CSS is the design, and JavaScript makes the page work.
- **Supabase:** gives a ready-made PostgreSQL database and an API, so I did not need to write a separate server. This let me focus on understanding the basics.
- **GitHub Pages:** free hosting for the live link.

## How it works (in simple words)

1. When the page opens, JavaScript asks the database for all leads and shows them as cards.
2. When you add, edit, delete or change the status of a lead, JavaScript sends that request to Supabase, then reloads the list so the screen always matches the database.
3. Search and filter work on the list already loaded, so they are instant.
4. Before saving, the form checks that the name and business are filled in, the email looks valid, and the phone number has 7 to 15 digits.

## Database setup

1. Create a free project at [supabase.com](https://supabase.com).
2. Open **SQL Editor**, paste the contents of `supabase-setup.sql`, and click **Run**. This creates the `leads` table, turns on security rules, and adds three sample leads.
3. Go to **Project Settings > API** (or the **Connect** button) and copy the **Project URL** and the **anon public key**.
4. Open `index.html` and replace `PASTE_YOUR_PROJECT_URL_HERE` and `PASTE_YOUR_ANON_PUBLIC_KEY_HERE` near the top of the script.

Note: this demo has no login, so anyone with the link can view and change the leads. A real product would add user login and stricter rules. Never put the `service_role` key in this file.

## How to run it

- **On your computer:** after adding your Supabase details, double-click `index.html` to open it in a browser.
- **Online:** upload the files to a GitHub repository, then go to **Settings > Pages**, choose the `main` branch and the root folder, and save. GitHub gives you a live link.

## Challenges I faced

- Learning how a frontend, a database and an API fit together, since I was new to this.
- Making sure the form only saves valid data, such as a proper email and phone number.
- Keeping the screen in sync with the database after every change (solved by reloading the list after each action).
- Making the layout work on both phones and desktops (solved with a flexible grid layout).

## Possible improvements

- Add user login so only the owner can see the leads.
- Add notes and follow-up dates for each lead.
- Add sorting and charts on the dashboard.
