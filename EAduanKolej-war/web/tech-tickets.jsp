<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Shift Board · EAduanKolej</title>
    <link rel="icon" href="assets/images/favicon.svg" type="image/svg+xml" />
    <link rel="stylesheet" href="assets/css/global.css" />
    <link rel="stylesheet" href="assets/css/tech-tickets.css" />
  </head>
  <body class="theme-tech">
    <a class="skip-link" href="#main">Skip to content</a>
    <div id="app-shell">
      <aside class="sidebar">
        <a class="brand" href="TechnicianServlet">
          <span class="brand-mark"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m3 10 9-7 9 7v10a1 1 0 0 1-1 1h-5v-7H9v7H4a1 1 0 0 1-1-1z"/></svg></span>
          <span>EAduan<span class="brand-accent">Kolej</span><small>ROOM MAINTENANCE</small></span>
        </a>
        <div class="sidebar-label">WORKSPACE</div>
        <nav aria-label="Technician navigation">
          <a class="nav-link active" aria-current="page" href="TechnicianServlet">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m14 6 4 4 3-3a6 6 0 0 1-8 7l-7 7-3-3 7-7a6 6 0 0 1 7-8z"/></svg>
            <span>Shift board</span><span class="nav-count">${total}</span>
          </a>
        </nav>
        <div class="sidebar-bottom">
          <a class="logout-link" href="logout.jsp">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M9 4H4v16h5M10 12h11m-4-4 4 4-4 4"/></svg>
            <span>Logout</span>
          </a>
        </div>
      </aside>
    </div>
    <main id="main" class="main" tabindex="-1">
      <header class="page-top">
        <div>
          <span class="eyebrow">TECHNICIAN PORTAL</span>
          <p class="breadcrumb">Maintenance <span>/</span> Shift board</p>
        </div>
        <div class="profile">
          <span class="avatar">${fn:substring(sessionScope.user.fullName, 0, 1)}</span>
          <div><strong><c:out value="${sessionScope.user.fullName}"/></strong><span>Technician · <c:out value="${sessionScope.user.department}"/></span></div>
        </div>
      </header>

      <section aria-label="Ticket counts by status" class="stats-grid">
        <div class="stat-card">
          <span class="stat-icon all"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="4" width="14" height="17" rx="2"/><path d="M9 4V2h6v2M9 10h6M9 14h6M9 18h3"/></svg></span>
          <span><span class="stat-label">Assigned to me</span><strong class="stat-number">${total}</strong></span>
        </div>
        <div class="stat-card">
          <span class="stat-icon pending"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg></span>
          <span><span class="stat-label">Pending</span><strong class="stat-number">${pending}</strong></span>
        </div>
        <div class="stat-card">
          <span class="stat-icon in-progress"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m14 6 4 4 3-3a6 6 0 0 1-8 7l-7 7-3-3 7-7a6 6 0 0 1 7-8z"/></svg></span>
          <span><span class="stat-label">In Progress</span><strong class="stat-number">${inProgress}</strong></span>
        </div>
        <div class="stat-card">
          <span class="stat-icon resolved"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="m7 12 3 3 7-7"/></svg></span>
          <span><span class="stat-label">Resolved</span><strong class="stat-number">${resolved}</strong></span>
        </div>
      </section>

      <section class="reports-section" aria-labelledby="tickets-heading">
        <div class="section-heading">
          <div>
            <h2 id="tickets-heading">My tickets <span class="count-badge">${total}</span></h2>
            <p>Tickets the admin has assigned to you. Update the status as you work.</p>
          </div>
        </div>
        <c:if test="${not empty reports}">
          <div class="table-wrap">
            <table class="report-table tech-table">
              <caption class="sr-only">Maintenance tickets assigned to you</caption>
              <thead>
                <tr>
                  <th scope="col">Ticket</th>
                  <th scope="col">Location</th>
                  <th scope="col">Reported</th>
                  <th scope="col">Priority</th>
                  <th scope="col">Status</th>
                  <th scope="col">Update</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="r" items="${reports}">
                  <tr>
                    <td>
                      <div>
                        <strong class="report-title"><c:out value="${r.title}"/></strong>
                        <span class="report-meta">ADK-${r.reportId}<span>·</span><c:out value="${r.category}"/><span>·</span><c:out value="${r.studentName}"/></span>
                        <span class="cell-secondary"><c:out value="${r.description}"/></span>
                      </div>
                    </td>
                    <td><strong class="room"><c:out value="${r.room}"/></strong><span class="cell-secondary">Block <c:out value="${r.block}"/></span></td>
                    <td class="date-cell"><fmt:formatDate value="${r.createdAt}" pattern="dd MMM yyyy"/></td>
                    <td><span class="priority priority-${fn:toLowerCase(r.priority)}"><span></span>${r.priority}</span></td>
                    <td><span class="status-badge status-${fn:toLowerCase(fn:replace(r.status, ' ', '-'))}"><span class="status-dot"></span>${r.status}</span></td>
                    <td>
                      <form action="TechnicianServlet" method="post">
                        <input type="hidden" name="reportId" value="${r.reportId}">
                        <select name="status" aria-label="New status for ADK-${r.reportId}">
                          <option ${r.status == 'Pending' ? 'selected' : ''}>Pending</option>
                          <option ${r.status == 'In Progress' ? 'selected' : ''}>In Progress</option>
                          <option ${r.status == 'Resolved' ? 'selected' : ''}>Resolved</option>
                        </select>
                        <button type="submit" class="button button-primary button-small">Save</button>
                      </form>
                    </td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </c:if>
        <c:if test="${empty reports}">
          <div class="empty-state">
            <h3>No tickets yet</h3>
            <p>When the admin assigns a ticket to you, it will show up here.</p>
          </div>
        </c:if>
      </section>

      <footer class="page-footer">
        <span>EAduanKolej <span class="footer-dot">·</span> Every fix makes college feel like home.</span>
      </footer>
    </main>
  </body>
</html>
