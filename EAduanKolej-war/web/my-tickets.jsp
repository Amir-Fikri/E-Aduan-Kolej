<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>My Reports · EAduanKolej</title>
    <link rel="icon" href="assets/images/favicon.svg" type="image/svg+xml" />
    <link rel="stylesheet" href="assets/css/global.css" />
    <link rel="stylesheet" href="assets/css/student-reports.css" />
  </head>
  <body>
    <a class="skip-link" href="#main">Skip to content</a>
    <div id="app-shell">
      <aside class="sidebar">
        <a class="brand" href="MyReportsServlet">
          <span class="brand-mark"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m3 10 9-7 9 7v10a1 1 0 0 1-1 1h-5v-7H9v7H4a1 1 0 0 1-1-1z"/></svg></span>
          <span>EAduan<span class="brand-accent">Kolej</span><small>ROOM MAINTENANCE</small></span>
        </a>
        <div class="sidebar-label">WORKSPACE</div>
        <nav aria-label="Student navigation">
          <a class="nav-link active" aria-current="page" href="MyReportsServlet">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="4" width="14" height="17" rx="2"/><path d="M9 4V2h6v2M9 10h6M9 14h6M9 18h3"/></svg>
            <span>My reports</span><span class="nav-count">${total}</span>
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
          <span class="eyebrow">ADUAN PORTAL</span>
          <p class="breadcrumb">Maintenance <span>/</span> My reports</p>
        </div>
        <div class="profile">
          <span class="avatar">${fn:substring(sessionScope.user.fullName, 0, 1)}</span>
          <div><strong><c:out value="${sessionScope.user.fullName}"/></strong><span>Student · <c:out value="${sessionScope.user.kolej}"/></span></div>
        </div>
      </header>
      <section class="welcome-banner">
        <div>
          <span class="eyebrow">A BETTER PLACE TO CALL HOME</span>
          <h1>Your room. Your reports.<br />All in one place.</h1>
          <p>Keep an eye on your repairs, from the first report to the final fix.</p>
        </div>
        <div class="banner-art" aria-hidden="true">
          <img src="assets/images/maintenance-banner.svg" alt="" width="260" height="190" />
        </div>
      </section>
      <section aria-label="Report counts by status" class="stats-grid">
        <div class="stat-card">
          <span class="stat-icon all"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5" y="4" width="14" height="17" rx="2"/><path d="M9 4V2h6v2M9 10h6M9 14h6M9 18h3"/></svg></span>
          <span><span class="stat-label">Total reports</span><strong class="stat-number">${total}</strong></span>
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
      <section class="reports-section" aria-labelledby="reports-heading">
        <div class="section-heading">
          <div>
            <h2 id="reports-heading">My reports <span class="count-badge">${total}</span></h2>
            <p>A little update on everything you’ve reported.</p>
          </div>
          <a class="button button-primary" href="submitReport.jsp"><span aria-hidden="true">＋</span> New report</a>
        </div>
        <c:if test="${not empty reports}">
          <div class="table-wrap">
            <table class="report-table">
              <caption class="sr-only">Your maintenance reports</caption>
              <thead>
                <tr>
                  <th scope="col">Report</th>
                  <th scope="col">Location</th>
                  <th scope="col">Date submitted</th>
                  <th scope="col">Priority</th>
                  <th scope="col">Status</th>
                  <th scope="col"><span class="sr-only">Actions</span></th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="r" items="${reports}">
                  <tr>
                    <td>
                      <div class="report-cell">
                        <span class="category-icon">
                          <c:choose>
                            <c:when test="${r.category == 'Electrical'}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m13 2-9 12h7l-1 8 10-12h-7z"/></svg></c:when>
                            <c:when test="${r.category == 'Plumbing'}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 2S4 11 4 15a8 8 0 0 0 16 0c0-4-8-13-8-13Z"/></svg></c:when>
                            <c:otherwise><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 12V4h12v8M4 12h16v5H4zM6 17v5m12-5v5"/></svg></c:otherwise>
                          </c:choose>
                        </span>
                        <div>
                          <a class="report-title" href="ViewReportServlet?id=${r.reportId}"><c:out value="${r.title}"/></a>
                          <span class="report-meta">ADK-${r.reportId}<span>·</span><c:out value="${r.category}"/></span>
                        </div>
                      </div>
                    </td>
                    <td><strong class="room"><c:out value="${r.room}"/></strong><span class="cell-secondary">Block <c:out value="${r.block}"/></span></td>
                    <td class="date-cell"><fmt:formatDate value="${r.createdAt}" pattern="dd MMM yyyy"/></td>
                    <td><span class="priority priority-${fn:toLowerCase(r.priority)}"><span></span>${r.priority}</span></td>
                    <td><span class="status-badge status-${fn:toLowerCase(fn:replace(r.status, ' ', '-'))}"><span class="status-dot"></span>${r.status}</span></td>
                    <td>
                      <a class="view-link" href="ViewReportServlet?id=${r.reportId}" aria-label="View report ADK-${r.reportId}">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12h14m-5-5 5 5-5 5"/></svg>
                      </a>
                    </td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </c:if>
        <c:if test="${empty reports}">
          <div class="empty-state">
            <h3>No reports yet</h3>
            <p>Found something broken in your room? Send your first report.</p>
            <a class="button button-secondary" href="submitReport.jsp">New report</a>
          </div>
        </c:if>
        <div class="list-footer">
          <span>Showing ${total} reports</span><span>Only your reports appear here.</span>
        </div>
      </section>
      <aside class="help-strip">
        <span class="help-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M12 11v6m0-10v1"/></svg></span>
        <div>
          <strong>Every report helps make college better.</strong>
          <p>Our maintenance team will update your report as the repair progresses.</p>
        </div>
      </aside>
      <footer class="page-footer">
        <span>EAduanKolej <span class="footer-dot">·</span> Made for a better college experience.</span>
      </footer>
    </main>
  </body>
</html>
