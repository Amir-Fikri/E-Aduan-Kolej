<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Aduan Kolej - Admin Management</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        body { 
            font-family: 'Poppins', sans-serif; 
            background-color: #f8fafc; 
            color: #1e293b; 
            margin: 0; 
            padding: 20px; 
        }
        
        .navbar { 
            background-color: #D97706; 
            color: #e5dbc8; 
            padding: 18px 30px; 
            border-radius: 24px; 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            margin-bottom: 30px;
        }
        
        .navbar h1 { 
            font-size: 20px; 
            font-weight: 600; 
            margin: 0; 
            color: #ffffff;
        }
        
        .nav-links a { 
            color: #e5dbc8; 
            text-decoration: none; 
            margin-left: 15px; 
            font-weight: 500; 
            padding: 8px 16px;
            border-radius: 10px;
            transition: all 0.2s ease;
        }
        .nav-links a:hover { 
            color: #ffffff; 
            background-color: #b45309; 
        }
        .nav-links a.active { 
            color: #1e293b; 
            background-color: #F59E08; 
            font-weight: 600; 
        }

        .container { 
            max-width: 1200px; 
            margin: auto; 
        }

        .page-header { 
            margin-bottom: 20px; 
        }

        .page-header h2 { 
            font-size: 22px; 
            font-weight: 600; 
            margin: 0; 
        }

        .table-card { 
            background-color: #ffffff; 
            border-radius: 18px; 
            padding: 20px; 
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04); 
            overflow-x: auto; 
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        table { 
            width: 100%; 
            border-collapse: collapse; 
            text-align: left; 
        }

        th { 
            background-color: #f8fafc; 
            color: #64748b; 
            padding: 14px; 
            font-size: 13px; 
            font-weight: 600; 
            border-bottom: 2px solid #e2e8f0; 
        }

        td { 
            padding: 16px 14px; 
            border-bottom: 1px solid #f1f5f9; 
            font-size: 14px; 
            vertical-align: middle; 
        }

        tr:hover { 
            background-color: #f8fafc; 
        }

        .badge { 
            padding: 4px 10px; 
            border-radius: 8px; 
            font-size: 12px; 
            font-weight: 600; 
            display: inline-block; 
        }

        .bg-high { background-color: #fef2f2; color: #dc2626; }
        .bg-medium { background-color: #fffbeb; color: #d97706; }
        .bg-low { background-color: #f0fdf4; color: #16a34a; }

        .dup-alert { 
            background-color: #fef2f2; 
            color: #b91c1c; 
            border: 1px solid #fca5a5; 
            padding: 4px 8px; 
            border-radius: 8px; 
            font-size: 11px; 
            font-weight: 600; 
        }

        select { 
            padding: 8px 12px; 
            border: 1px solid #cbd5e1; 
            border-radius: 10px; 
            font-family: 'Poppins', sans-serif;
            font-size: 13px; 
        }

        .btn { 
            padding: 8px 14px; 
            border: none; 
            border-radius: 10px; 
            cursor: pointer; 
            font-family: 'Poppins', sans-serif;
            font-weight: 600; 
            font-size: 13px; 
            transition: all 0.2s ease; 
        }

        .btn-primary { 
            background-color: #F59E08; 
            color: #1e293b; 
        }

        .btn-primary:hover { 
            background-color: #D97706; 
            color: #ffffff; 
        }

        .btn-danger { 
            background-color: #ef4444; 
            color: white; 
        }

        .btn-danger:hover { 
            background-color: #b91c1c; 
        }
    </style>
</head>
<body>

    <div class="navbar">
        <h1>E-Aduan Kolej | Admin Portal</h1>
        <div class="nav-links">
            <a href="DashboardServlet">Dashboard</a>
            <a href="AdminTicketServlet" class="active">Manage Tickets</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </div>

    <div class="container">

        <div class="page-header">
            <h2>Hostel Maintenance Tickets</h2>
        </div>

        <div class="table-card">
            <table>
                <thead>
                    <tr>
                        <th>Ticket ID</th>
                        <th>Student & Room</th>
                        <th>Category</th>
                        <th>Priority</th>
                        <th>Status</th>
                        <th>Duplicate Status</th>
                        <th>Assigned Technician</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="r" items="${reports}">
                        <tr>
                            <td><strong>#ADK-${r.reportId}</strong></td>
                            <td><c:out value="${r.studentName}"/><br><small style="color: #64748b;">Block <c:out value="${r.block}"/> / Room <c:out value="${r.room}"/> (<fmt:formatDate value="${r.createdAt}" pattern="dd MMM, h:mm a"/>)</small></td>
                            <td><c:out value="${r.category}"/></td>
                            <td><span class="badge bg-${fn:toLowerCase(r.priority)}">${r.priority}</span></td>
                            <td>${r.status}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${r.duplicate}"><span class="dup-alert">⚠️ DUPLICATE (&lt;24h)</span></c:when>
                                    <c:otherwise><span style="color: #16a34a; font-size: 12px; font-weight: 600;">✓ Original Report</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <form action="AdminTicketServlet" method="POST" style="display:flex; gap: 6px;">
                                    <input type="hidden" name="ticketId" value="${r.reportId}">
                                    <select name="techId">
                                        <option value="">-- Assign --</option>
                                        <c:forEach var="t" items="${technicians}">
                                            <option value="${t.userId}" ${t.userId == r.technicianId ? 'selected' : ''}><c:out value="${t.fullName}"/> (<c:out value="${t.department}"/>)</option>
                                        </c:forEach>
                                    </select>
                                    <button type="submit" class="btn btn-primary">Save</button>
                                </form>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${r.duplicate}">
                                        <form action="AdminTicketServlet" method="POST" onsubmit="return confirm('Delete this duplicate report?');">
                                            <input type="hidden" name="action" value="DELETE">
                                            <input type="hidden" name="ticketId" value="${r.reportId}">
                                            <button type="submit" class="btn btn-danger">Delete</button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <button class="btn btn-danger" disabled style="opacity: 0.35; cursor: not-allowed;">Delete</button>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty reports}">
                        <tr><td colspan="8">No tickets yet.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>

    </div>

</body>
</html>
