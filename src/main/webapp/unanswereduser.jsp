<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Unanswered Users</title>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>

    <style>
        body, html {
            margin: 0;
            padding: 0;
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #a7f3d0 0%, #bfdbfe 100%);
            color: #374151;
            min-height: 100vh;
        }

        .content {
            margin-top: 56px;
            margin-left: 220px;
            padding: 30px;
            min-height: calc(100vh - 56px);
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            padding: 35px;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
        }

        .page-header {
            text-align: center;
            margin-bottom: 35px;
            padding-bottom: 25px;
            border-bottom: 3px solid #e0e7ff;
        }

        .page-header h2 {
            font-size: 2.2rem;
            font-weight: 800;
            background: linear-gradient(135deg, #10b981 0%, #3b82f6 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin: 0 0 10px 0;
            display: inline-flex;
            align-items: center;
            gap: 12px;
        }

        .page-header p {
            color: #64748b;
            font-size: 1rem;
            margin: 0;
        }

        .stats-card {
            background: white;
            border: 2px solid #e0e7ff;
            border-radius: 16px;
            padding: 24px;
            text-align: center;
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
        }

        .stats-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #10b981, #3b82f6);
        }

        .stats-card .icon {
            font-size: 2.5rem;
            margin-bottom: 12px;
            color: #3b82f6;
        }

        .stats-card .number {
            font-size: 2.8rem;
            font-weight: 800;
            background: linear-gradient(135deg, #10b981, #3b82f6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 8px;
        }

        .stats-card .label {
            font-size: 1rem;
            color: #64748b;
            font-weight: 600;
        }

        .export-btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 14px 26px;
            border-radius: 12px;
            border: none;
            background: linear-gradient(135deg, #10b981, #06b6d4);
            color: white;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
            margin-bottom: 25px;
        }

        .export-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(16, 185, 129, 0.4);
        }

        .export-btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .table-wrapper {
            overflow-x: auto;
            border-radius: 16px;
            margin-bottom: 25px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.92rem;
            background: white;
        }

        thead tr {
            background: linear-gradient(135deg, #dbeafe, #e0e7ff);
        }

        thead tr th {
            color: #1e40af;
            font-weight: 700;
            padding: 18px 22px;
            text-align: left;
            border-bottom: 2px solid #93c5fd;
        }

        thead tr th i {
            margin-right: 6px;
        }

        tbody tr {
            background: white;
            border-bottom: 1px solid #e2e8f0;
            transition: all 0.2s;
        }

        tbody tr:hover {
            background: #f8fafc;
            transform: scale(1.002);
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        tbody tr td {
            padding: 18px 22px;
            color: #334155;
        }

        tbody tr td:first-child {
            font-weight: 600;
            color: #3b82f6;
        }

        .action-btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 16px;
            background: linear-gradient(135deg, #3b82f6, #2563eb);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.85rem;
            text-decoration: none;
            transition: all 0.3s;
            cursor: pointer;
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(59, 130, 246, 0.4);
            color: white;
        }

        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .pagination a {
            padding: 12px 18px;
            border-radius: 10px;
            border: 2px solid #e2e8f0;
            background: white;
            color: #475569;
            text-decoration: none;
            transition: all 0.3s;
            font-weight: 600;
            font-size: 0.9rem;
            min-width: 44px;
            text-align: center;
        }

        .pagination a:hover {
            background: #f8fafc;
            border-color: #3b82f6;
            color: #3b82f6;
            transform: translateY(-2px);
        }

        .pagination a.active {
            background: linear-gradient(135deg, #10b981, #3b82f6);
            border-color: transparent;
            color: white;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
        }

        .empty-state {
            text-align: center;
            padding: 80px 20px;
            color: #94a3b8;
        }

        .empty-state i {
            font-size: 5rem;
            margin-bottom: 24px;
            opacity: 0.3;
            color: #cbd5e1;
        }

        .empty-state p {
            font-size: 1.1rem;
            font-weight: 600;
        }

        @media (max-width: 768px) {
            .content {
                margin-left: 0;
                padding: 15px;
            }

            .container {
                padding: 20px;
            }

            .page-header h2 {
                font-size: 1.6rem;
            }

            table {
                font-size: 0.85rem;
            }

            thead tr th,
            tbody tr td {
                padding: 12px 14px;
            }
        }
    </style>
</head>

<body>

<jsp:include page="adminNav.jsp" />

<div class="content">
    <div class="container">

        <div class="page-header">
            <h2>
                <i class="fas fa-user-clock"></i>
                Unanswered Users Report
            </h2>
            <p>Users with pending questions requiring attention</p>
        </div>

        <%
            int page1 = 1;
            int limit = 10;

            if (request.getParameter("page") != null) {
                page1 = Integer.parseInt(request.getParameter("page"));
            }
            int offset = (page1 - 1) * limit;

            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/chatbot","root","root");

            PreparedStatement ps1 = con.prepareStatement(
                    "SELECT COUNT(*) FROM registration WHERE r_id IN (SELECT DISTINCT user_id FROM unanswered_user_chat)"
            );
            ResultSet rs1 = ps1.executeQuery();
            rs1.next();
            int totalRecords = rs1.getInt(1);
            int totalPages = (int)Math.ceil(totalRecords * 1.0 / limit);
        %>

        <div class="stats-card">
            <div class="icon"><i class="fas fa-users"></i></div>
            <div class="number"><%= totalRecords %></div>
            <div class="label">Total Unanswered Users</div>
        </div>

        <button class="export-btn" id="exportPdfBtn">
            <i class="fas fa-file-pdf"></i>
            Export PDF Report
        </button>

        <div class="table-wrapper">
            <table id="usersTable">
                <thead>
                <tr>
                    <th><i class="fas fa-hashtag"></i> User ID</th>
                    <th><i class="fas fa-user"></i> User Name</th>
                    <th><i class="fas fa-cog"></i> Action</th>
                </tr>
                </thead>

                <tbody>
                <%
                    PreparedStatement ps = con.prepareStatement(
                            "SELECT r_id, r_fullname FROM registration WHERE r_id IN " +
                                    "(SELECT DISTINCT user_id FROM unanswered_user_chat) LIMIT ?, ?"
                    );
                    ps.setInt(1, offset);
                    ps.setInt(2, limit);
                    ResultSet rs = ps.executeQuery();

                    boolean hasRecords = false;
                    while(rs.next()) {
                        hasRecords = true;
                        String userId = rs.getString(1);
                        String userName = rs.getString(2);
                %>

                <tr data-id="<%= userId %>" data-name="<%= userName %>">
                    <td><%= userId %></td>
                    <td><%= userName %></td>
                    <td>
                        <a class="action-btn" href="unansweredquestion.jsp?uid=<%= userId %>">
                            <i class="fas fa-eye"></i>
                            View Questions
                        </a>
                    </td>
                </tr>

                <%
                    }

                    if (!hasRecords) {
                %>
                <tr>
                    <td colspan="3" class="empty-state">
                        <i class="fas fa-check-circle"></i>
                        <p>No unanswered users found. Great job!</p>
                    </td>
                </tr>
                <%
                    }

                    rs.close(); ps.close();
                    rs1.close(); ps1.close();
                    con.close();
                %>
                </tbody>
            </table>
        </div>

        <% if (totalPages > 1) { %>
        <div class="pagination">
            <%
                for (int i = 1; i <= totalPages; i++) {
            %>
            <a href="unansweredusers.jsp?page=<%= i %>" class="<%= (i == page1 ? "active" : "") %>">
                <%= i %>
            </a>
            <% } %>
        </div>
        <% } %>

        <input type="hidden" id="totalRecordsValue" value="<%= totalRecords %>">

    </div>
</div>

<script>
    document.getElementById('exportPdfBtn').addEventListener('click', async function () {
        const exportBtn = this;
        const originalText = exportBtn.innerHTML;

        exportBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Generating PDF...';
        exportBtn.disabled = true;

        try {
            const allRecords = fetchAllRecords();
            const pdfContent = createPdfContent(allRecords);

            const opt = {
                margin: [15, 15, 15, 15],
                filename: 'Unanswered_Users_Report_' + new Date().toISOString().split('T')[0] + '.pdf',
                image: { type: 'jpeg', quality: 0.98 },
                html2canvas: { scale: 2, useCORS: true, letterRendering: true },
                jsPDF: { unit: 'mm', format: 'a4', orientation: 'portrait' },
                pagebreak: { mode: ['avoid-all', 'css'] }
            };

            await html2pdf().set(opt).from(pdfContent).save();
            alert('PDF generated successfully!');

        } catch (error) {
            console.error('Error generating PDF:', error);
            alert('Error generating PDF. Please try again.');
        } finally {
            exportBtn.innerHTML = originalText;
            exportBtn.disabled = false;
        }
    });

    function fetchAllRecords() {
        const rows = document.querySelectorAll('#usersTable tbody tr[data-id]');
        const data = [];

        rows.forEach(r => {
            data.push({
                id: r.dataset.id || '',
                name: r.dataset.name || ''
            });
        });

        return data;
    }

    function createPdfContent(records) {
        const now = new Date();
        const currentDate = now.toLocaleDateString('en-US', {
            year: 'numeric',
            month: 'long',
            day: 'numeric'
        });

        const currentTime = now.toLocaleTimeString('en-US', {
            hour: '2-digit',
            minute: '2-digit',
            hour12: true
        });

        const wrapper = document.createElement('div');
        wrapper.style.cssText = 'font-family: Arial, sans-serif; padding: 50px 60px; background: white; color: #000000;';

        // Header
        const header = document.createElement('div');
        header.style.cssText = 'text-align: center; margin-bottom: 30px; padding-bottom: 25px; border-bottom: 3px solid #7b8fe8;';

        const title = document.createElement('h1');
        title.textContent = 'Unanswered Users Report';
        title.style.cssText = 'color: #333333; font-weight: bold; margin: 0 0 15px 0; font-size: 28px;';
        header.appendChild(title);

        const genText = document.createElement('p');
        genText.textContent = 'Generated on: ' + currentDate + ' at ' + currentTime;
        genText.style.cssText = 'color: #888888; margin: 8px 0; font-size: 13px;';
        header.appendChild(genText);

        const totalText = document.createElement('p');
        totalText.textContent = 'Total Unanswered Users: ' + records.length;
        totalText.style.cssText = 'color: #888888; margin: 8px 0; font-size: 13px;';
        header.appendChild(totalText);

        wrapper.appendChild(header);

        // Table Section
        const tableSection = document.createElement('div');
        tableSection.style.marginTop = '20px';

        const tableTitle = document.createElement('h2');
        tableTitle.textContent = 'User Details';
        tableTitle.style.cssText = 'color: #1e40af; font-size: 18px; margin: 0 0 15px 0; padding-bottom: 10px; border-bottom: 2px solid #3b82f6;';
        tableSection.appendChild(tableTitle);

        if (records.length === 0) {
            const emptyMsg = document.createElement('p');
            emptyMsg.textContent = 'No unanswered users found.';
            emptyMsg.style.cssText = 'text-align: center; color: #94a3b8; padding: 40px 20px;';
            tableSection.appendChild(emptyMsg);
        } else {
            records.forEach((record, index) => {
                const recordDiv = document.createElement('div');
                recordDiv.style.cssText = 'margin-bottom: 15px; padding: 15px; background: ' +
                    (index % 2 === 0 ? '#f8fafc' : '#ffffff') +
                    '; border-radius: 8px; border: 1px solid #e2e8f0; page-break-inside: avoid;';

                recordDiv.innerHTML =
                    '<div style="display: flex; justify-content: space-between; margin-bottom: 8px;">' +
                    '<strong style="color: #3b82f6; font-size: 13px;">User ID: ' + record.id + '</strong>' +
                    '</div>' +
                    '<div style="font-size: 12px; color: #333;"><strong>Name:</strong> ' + record.name + '</div>';

                tableSection.appendChild(recordDiv);
            });
        }

        wrapper.appendChild(tableSection);

        // Footer
        const footer = document.createElement('div');
        footer.style.cssText = 'margin-top: 50px; text-align: center; color: #bbbbbb; font-size: 11px; line-height: 1.8;';

        const year = now.getFullYear();

        const line1 = document.createElement('p');
        line1.textContent = 'This report was automatically generated by the Admin Management System';
        line1.style.margin = '6px 0';
        footer.appendChild(line1);

        const line2 = document.createElement('p');
        line2.textContent = '© ' + year + ' All Rights Reserved';
        line2.style.margin = '6px 0';
        footer.appendChild(line2);

        const line3 = document.createElement('p');
        line3.textContent = 'Note: This report contains all users with unanswered questions.';
        line3.style.cssText = 'margin: 6px 0; font-style: italic;';
        footer.appendChild(line3);

        wrapper.appendChild(footer);

        return wrapper;
    }
</script>

</body>
</html>