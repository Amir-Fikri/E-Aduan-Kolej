<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Aduan Kolej - Admin Dashboard</title>
    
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

        .container { max-width: 1200px; margin: auto; }
        .page-header { margin-bottom: 24px; }
        .page-header h2 { font-size: 22px; font-weight: 600; margin: 0; }

        .metrics-grid { 
            display: grid; 
            grid-template-columns: repeat(4, 1fr); 
            gap: 20px; 
            margin-bottom: 30px; 
        }

        .card { 
            background-color: #ffffff; 
            border-radius: 18px; 
            padding: 20px; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.04); 
            text-align: center; 
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
        }

        .card h3 { 
            font-size: 13px; 
            color: #64748b; 
            text-transform: uppercase; 
            letter-spacing: 0.5px;
            margin-bottom: 8px; 
        }

        .card .number { 
            font-size: 32px; 
            font-weight: 700; 
            color: #1e293b; 
        }

        .dashboard-grid { 
            display: grid; 
            grid-template-columns: 1fr 1fr; 
            gap: 20px; 
            margin-bottom: 30px; 
        }

        .chart-box { 
            background-color: #ffffff; 
            border-radius: 18px; 
            padding: 20px; 
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04); 
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .chart-box:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 22px rgba(0,0,0,0.07);
        }

        .chart-box h4 { 
            font-size: 15px; 
            font-weight: 600; 
            color: #1e293b; 
            margin-top: 0;
            margin-bottom: 14px; 
            padding-bottom: 8px; 
            border-bottom: 2px solid #f1f5f9; 
        }

        .chart-container {
            display: flex;
            flex-direction: column;
            gap: 16px;
            padding: 10px 0;
        }

        .chart-row {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .chart-label {
            display: flex;
            justify-content: space-between;
            font-size: 13px;
            font-weight: 500;
            color: #475569;
        }

        .bar-background {
            background-color: #f1f5f9;
            border-radius: 8px;
            height: 18px;
            width: 100%;
            overflow: hidden;
        }

        .bar-fill {
            height: 100%;
            border-radius: 8px;
            transition: width 0.4s ease;
        }

        .fill-block-a { background-color: #F59E08; width: 70%; }
        .fill-block-b { background-color: #ef4444; width: 90%; }
        .fill-block-c { background-color: #10b981; width: 45%; }

        .fill-electrical { background-color: #ef4444; width: 45%; }
        .fill-plumbing { background-color: #3b82f6; width: 35%; }
        .fill-furniture { background-color: #10b981; width: 20%; }

        .tech-card-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-top: 10px;
        }

        .tech-card {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 16px;
            display: flex;
            flex-direction: column;
            gap: 8px;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .tech-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.06);
        }

        .tech-name { font-weight: 600; font-size: 14px; color: #1e293b; }
        .tech-dept { font-size: 12px; color: #64748b; }
        .tech-stats { font-size: 20px; font-weight: 700; color: #D97706; margin-top: 4px; }
    </style>
</head>
<body>

    <div class="navbar">
        <h1>E-Aduan Kolej | Admin Portal</h1>
        <div class="nav-links">
            <a href="DashboardServlet" class="active">Dashboard</a>
            <a href="AdminTicketServlet">Manage Tickets</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </div>

    <div class="container">
        <div class="page-header">
            <h2>System Overview & Analytics</h2>
        </div>

        <div class="metrics-grid">
            <div class="card">
                <h3>Total Complaints</h3>
                <div class="number">${totalReports}</div>
            </div>
            <div class="card">
                <h3>Pending</h3>
                <div class="number" style="color: #ef4444;">${pending}</div>
            </div>
            <div class="card">
                <h3>In Progress</h3>
                <div class="number" style="color: #d97706;">${inProgress}</div>
            </div>
            <div class="card">
                <h3>Resolved Repairs</h3>
                <div class="number" style="color: #16a34a;">${resolved}</div>
            </div>
        </div>

        <div class="page-header">
            <h2>Total Users by Role</h2>
        </div>
        <div class="metrics-grid">
            <div class="card">
                <h3>Total Users</h3>
                <div class="number">${totalUsers}</div>
            </div>
            <div class="card">
                <h3>Students</h3>
                <div class="number">${students}</div>
            </div>
            <div class="card">
                <h3>Technicians</h3>
                <div class="number">${technicians}</div>
            </div>
            <div class="card">
                <h3>Admins</h3>
                <div class="number">${admins}</div>
            </div>
        </div>

        <div class="dashboard-grid">

            <div class="chart-box">
                <h4>Ticket Volume by Block</h4>
                <div class="chart-container">
                    <div class="chart-row">
                        <div class="chart-label"><span>Block A</span> <strong>${blockA} Tickets</strong></div>
                        <div class="bar-background"><div class="bar-fill fill-block-a" style="width: ${totalReports == 0 ? 0 : blockA * 100 / totalReports}%;"></div></div>
                    </div>
                    <div class="chart-row">
                        <div class="chart-label"><span>Block B</span> <strong>${blockB} Tickets</strong></div>
                        <div class="bar-background"><div class="bar-fill fill-block-b" style="width: ${totalReports == 0 ? 0 : blockB * 100 / totalReports}%;"></div></div>
                    </div>
                    <div class="chart-row">
                        <div class="chart-label"><span>Block C</span> <strong>${blockC} Tickets</strong></div>
                        <div class="bar-background"><div class="bar-fill fill-block-c" style="width: ${totalReports == 0 ? 0 : blockC * 100 / totalReports}%;"></div></div>
                    </div>
                </div>
            </div>

            <div class="chart-box">
                <h4>Ticket Volume by Category</h4>
                <div class="chart-container">
                    <div class="chart-row">
                        <div class="chart-label"><span>Electrical</span> <strong>${electrical} Tickets</strong></div>
                        <div class="bar-background"><div class="bar-fill fill-electrical" style="width: ${totalReports == 0 ? 0 : electrical * 100 / totalReports}%;"></div></div>
                    </div>
                    <div class="chart-row">
                        <div class="chart-label"><span>Plumbing</span> <strong>${plumbing} Tickets</strong></div>
                        <div class="bar-background"><div class="bar-fill fill-plumbing" style="width: ${totalReports == 0 ? 0 : plumbing * 100 / totalReports}%;"></div></div>
                    </div>
                    <div class="chart-row">
                        <div class="chart-label"><span>Furniture</span> <strong>${furniture} Tickets</strong></div>
                        <div class="bar-background"><div class="bar-fill fill-furniture" style="width: ${totalReports == 0 ? 0 : furniture * 100 / totalReports}%;"></div></div>
                    </div>
                </div>
            </div>

        </div>

        <div class="chart-box" style="margin-bottom: 30px;">
            <h4>Technician Workload</h4>
            <div class="tech-card-grid">
                <c:forEach var="t" items="${techList}">
                    <div class="tech-card">
                        <div class="tech-name"><c:out value="${t.fullName}"/></div>
                        <div class="tech-dept"><c:out value="${t.department}"/></div>
                        <div class="tech-stats">${t.resolvedCount} <span style="font-size: 12px; font-weight: 500; color: #64748b;">Resolved</span></div>
                    </div>
                </c:forEach>
            </div>
        </div>

    </div>

</body>
</html>
