# E-Aduan Kolej

Hostel room maintenance complaint system for students, technicians and admins. CSC584 Enterprise Programming group project.

## Storyboard

Clone the repository and open **[`docs/index.html`](docs/index.html)** in a browser. No setup is needed.

The storyboard is a static HTML copy of each page with sample data, kept in the [`docs`](docs) folder. The ERD is at [`docs/ERD-E-Aduan-Kolej.png`](docs/ERD-E-Aduan-Kolej.png).

## Pages

| Role | Page | JSP |
|---|---|---|
| Student | Register | `register.jsp` |
| All | Login | `login.jsp` |
| Student | My reports | `my-tickets.jsp` |
| Student | Submit report | `submitReport.jsp` |
| Student | Report details | `reportResult.jsp` |
| Technician | Shift board | `tech-tickets.jsp` |
| Admin | Dashboard | `dashboard.jsp` |
| Admin | Manage tickets | `admin-tickets.jsp` |
| All | Logout | `logout.jsp` |

The working system is in [`EAduanKolej-war`](EAduanKolej-war): JSP pages in `web/`, servlets in `src/java/controller/`, and DAO classes in `src/java/model/`.

## Running the system

1. Open the project in NetBeans 8.2 with GlassFish 4.1.1 and JDK 8.
2. Start Java DB and run [`database.sql`](database.sql) on `jdbc:derby://localhost:1527/EAduanDB` (user `app`, password `app`).
3. Run the project and open `login.jsp`.
