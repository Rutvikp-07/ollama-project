<%@ page import="java.util.List" %>
<%@ page import="com.models.ChatUser" %>
<%@ page import="com.services.ChatUserService" %>
<%@ page import="com.configuration.jdbcconnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Chat History - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>

    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #a7f3d0 0%, #bfdbfe 100%);
            margin: 0;
            padding: 0;
            color: #344054;
            min-height: 100vh;
        }

        /* Content area adjusted for navbar and sidebar */
        .content {
            margin-top: 56px;
            margin-left: 220px;
            padding: 20px;
            min-height: calc(100vh - 56px);
        }

        h1 {
            text-align: center;
            background: linear-gradient(135deg, #10b981 0%, #3b82f6 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin: 40px 0 20px 0;
            font-weight: 700;
            font-size: 2rem;
        }

        /* Action Bar */
        .action-bar {
            max-width: 1100px;
            margin: 0 auto 20px auto;
            padding: 0 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .search-box {
            flex: 1;
            min-width: 250px;
            position: relative;
        }

        .search-box input {
            width: 100%;
            padding: 12px 45px 12px 20px;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            font-size: 0.95rem;
            outline: none;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            box-sizing: border-box;
        }

        .search-box input:focus {
            border-color: #10b981;
            background: white;
            box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
        }

        .search-box i {
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
        }

        .export-btn {
            background: linear-gradient(135deg, #10b981, #06b6d4);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.95rem;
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

        .dashboard-container {
            max-width: 1100px;
            margin: 0 auto 60px auto;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 30px 25px;
            border-radius: 16px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            font-size: 0.9rem;
        }

        thead tr th {
            background: linear-gradient(135deg, #10b981 0%, #3b82f6 100%);
            color: #ffffff;
            font-weight: 600;
            padding: 15px 20px;
            text-align: left;
            user-select: none;
            white-space: nowrap;
            position: sticky;
            top: 0;
            z-index: 10;
        }

        thead tr th:first-child {
            border-radius: 12px 0 0 0;
        }

        thead tr th:last-child {
            border-radius: 0 12px 0 0;
        }

        tbody tr {
            background: white;
            transition: all 0.3s ease;
        }

        tbody tr:hover {
            background: #f0fdf4;
            transform: scale(1.01);
        }

        tbody tr td {
            padding: 15px 20px;
            color: #334155;
            border-bottom: 1px solid #e2e8f0;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        tbody tr:last-child td:first-child {
            border-radius: 0 0 0 12px;
        }

        tbody tr:last-child td:last-child {
            border-radius: 0 0 12px 0;
        }

        .id-badge {
            background: #d1fae5;
            color: #065f46;
            padding: 4px 10px;
            border-radius: 6px;
            font-weight: 600;
            display: inline-block;
        }

        .user-id-badge {
            background: #dbeafe;
            color: #1e40af;
            padding: 4px 10px;
            border-radius: 6px;
            font-weight: 600;
            display: inline-block;
        }

        .action-btn {
            padding: 8px 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 0.85rem;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            text-decoration: none;
            color: #fff;
            user-select: none;
            background: linear-gradient(135deg, #10b981, #3b82f6);
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
        }

        .error-row {
            background: #fee2e2 !important;
            color: #991b1b;
            font-weight: 600;
            text-align: center;
        }

        /* Pagination Styles */
        .pagination-container {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 15px;
            margin-top: 30px;
            padding: 20px;
            flex-wrap: wrap;
        }

        .pagination-info {
            color: #64748b;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .pagination-buttons {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .page-btn {
            background: white;
            border: 2px solid #e2e8f0;
            color: #64748b;
            padding: 8px 14px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            min-width: 40px;
        }

        .page-btn:hover:not(:disabled) {
            border-color: #10b981;
            color: #10b981;
            transform: translateY(-2px);
        }

        .page-btn.active {
            background: linear-gradient(135deg, #10b981 0%, #3b82f6 100%);
            color: white;
            border-color: transparent;
        }

        .page-btn:disabled {
            opacity: 0.4;
            cursor: not-allowed;
        }

        .page-size-selector {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-left: 20px;
        }

        .page-size-selector select {
            padding: 8px 12px;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            background: white;
            color: #64748b;
            font-weight: 600;
            cursor: pointer;
            outline: none;
            transition: all 0.3s ease;
        }

        .page-size-selector select:focus {
            border-color: #10b981;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .content {
                margin-left: 0;
                padding: 15px;
            }

            .dashboard-container {
                padding: 20px 15px;
            }

            h1 {
                font-size: 1.6rem;
                margin: 30px 0 20px 0;
            }

            .action-bar {
                flex-direction: column;
                align-items: stretch;
                padding: 0 15px;
            }

            .search-box {
                min-width: 100%;
            }

            .export-btn {
                width: 100%;
                justify-content: center;
            }

            table {
                font-size: 0.85rem;
            }

            tbody tr td, thead tr th {
                padding: 10px 12px;
            }

            .pagination-container {
                flex-direction: column;
                gap: 10px;
            }

            .page-size-selector {
                margin-left: 0;
            }
        }
    </style>
</head>
<body>

<!-- Include Navbar -->
<jsp:include page="adminNav.jsp" />

<div class="content">
    <h1><i class="fas fa-comments"></i> Chat History</h1>

    <!-- Action Bar -->
    <div class="action-bar">
        <div class="search-box">
            <input type="text" id="searchInput" placeholder="Search by user ID or name..." onkeyup="searchTable()">
            <i class="fas fa-search"></i>
        </div>
        <button class="export-btn" id="exportPdfBtn" onclick="exportToPDF()">
            <i class="fas fa-file-pdf"></i>
            Export PDF Report
        </button>
    </div>

    <div class="dashboard-container">
        <table id="chatTable" aria-label="Chat history table">
            <thead>
            <tr>
                <th>#</th>
                <th>User ID</th>
                <th>Name</th>
                <th>Action</th>
            </tr>
            </thead>
            <tbody>
            <%
                try {
                    ChatUserService cs = new ChatUserService(jdbcconnection.getConnection());
                    List<ChatUser> users = cs.getAllUsers();
                    int i = 1;
                    for (ChatUser u : users) {
            %>
            <tr>
                <td><span class="id-badge"><%= i++ %></span></td>
                <td><span class="user-id-badge"><%= u.getUser_id() %></span></td>
                <td><%= u.getName() %></td>
                <td>
                    <a href="chatconversation.html.jsp?userId=<%= u.getUser_id() %>" class="action-btn">
                        <i class="fas fa-eye"></i>
                        View Chat
                    </a>
                </td>
            </tr>
            <%
                }
            } catch (Exception e) {
                e.printStackTrace();
            %>
            <tr class="error-row">
                <td colspan="4">
                    <i class="fas fa-exclamation-triangle"></i>
                    Error loading users.
                </td>
            </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <!-- Pagination -->
        <div class="pagination-container">
            <div class="pagination-info" id="paginationInfo">
                Showing <span id="startRecord">0</span> to <span id="endRecord">0</span> of <span id="totalRecords">0</span> users
            </div>

            <div class="pagination-buttons" id="paginationButtons">
                <button class="page-btn" onclick="changePage('first')" id="firstBtn">
                    <i class="fas fa-angles-left"></i>
                </button>
                <button class="page-btn" onclick="changePage('prev')" id="prevBtn">
                    <i class="fas fa-angle-left"></i>
                </button>
                <span id="pageNumbers"></span>
                <button class="page-btn" onclick="changePage('next')" id="nextBtn">
                    <i class="fas fa-angle-right"></i>
                </button>
                <button class="page-btn" onclick="changePage('last')" id="lastBtn">
                    <i class="fas fa-angles-right"></i>
                </button>
            </div>

            <div class="page-size-selector">
                <label for="pageSize" style="color: #64748b; font-weight: 500;">Show:</label>
                <select id="pageSize" onchange="changePageSize()">
                    <option value="5">5</option>
                    <option value="10" selected>10</option>
                    <option value="25">25</option>
                    <option value="50">50</option>
                    <option value="100">100</option>
                </select>
            </div>
        </div>
    </div>
</div>

<script>
    let currentPage = 1;
    let rowsPerPage = 10;
    let allRows = [];
    let filteredRows = [];

    // Initialize on page load
    window.onload = function() {
        const table = document.getElementById('chatTable');
        const tbody = table.querySelector('tbody');
        allRows = Array.from(tbody.querySelectorAll('tr')).filter(row => !row.classList.contains('error-row'));
        filteredRows = [...allRows];
        updatePagination();
        displayPage(currentPage);
    };

    function displayPage(page) {
        const start = (page - 1) * rowsPerPage;
        const end = start + rowsPerPage;

        // Hide all rows first
        allRows.forEach(row => row.style.display = 'none');

        // Show only current page rows
        filteredRows.slice(start, end).forEach(row => row.style.display = '');

        updatePaginationInfo(start, end);
        updatePaginationButtons();
    }

    function updatePaginationInfo(start, end) {
        const total = filteredRows.length;
        document.getElementById('startRecord').textContent = total > 0 ? start + 1 : 0;
        document.getElementById('endRecord').textContent = Math.min(end, total);
        document.getElementById('totalRecords').textContent = total;
    }

    function updatePaginationButtons() {
        const totalPages = Math.ceil(filteredRows.length / rowsPerPage);

        // Update navigation buttons
        document.getElementById('firstBtn').disabled = currentPage === 1;
        document.getElementById('prevBtn').disabled = currentPage === 1;
        document.getElementById('nextBtn').disabled = currentPage === totalPages || totalPages === 0;
        document.getElementById('lastBtn').disabled = currentPage === totalPages || totalPages === 0;

        // Create page number buttons
        const pageNumbers = document.getElementById('pageNumbers');
        pageNumbers.innerHTML = '';

        if (totalPages <= 7) {
            // Show all pages if 7 or fewer
            for (let i = 1; i <= totalPages; i++) {
                pageNumbers.appendChild(createPageButton(i));
            }
        } else {
            // Show smart pagination
            pageNumbers.appendChild(createPageButton(1));

            if (currentPage > 3) {
                pageNumbers.appendChild(createEllipsis());
            }

            const start = Math.max(2, currentPage - 1);
            const end = Math.min(totalPages - 1, currentPage + 1);

            for (let i = start; i <= end; i++) {
                pageNumbers.appendChild(createPageButton(i));
            }

            if (currentPage < totalPages - 2) {
                pageNumbers.appendChild(createEllipsis());
            }

            if (totalPages > 1) {
                pageNumbers.appendChild(createPageButton(totalPages));
            }
        }
    }

    function createPageButton(pageNum) {
        const btn = document.createElement('button');
        btn.className = 'page-btn' + (pageNum === currentPage ? ' active' : '');
        btn.textContent = pageNum;
        btn.onclick = () => goToPage(pageNum);
        return btn;
    }

    function createEllipsis() {
        const span = document.createElement('span');
        span.textContent = '...';
        span.style.color = '#94a3b8';
        span.style.padding = '0 8px';
        return span;
    }

    function goToPage(page) {
        currentPage = page;
        displayPage(currentPage);
    }

    function changePage(direction) {
        const totalPages = Math.ceil(filteredRows.length / rowsPerPage);

        switch(direction) {
            case 'first':
                currentPage = 1;
                break;
            case 'prev':
                if (currentPage > 1) currentPage--;
                break;
            case 'next':
                if (currentPage < totalPages) currentPage++;
                break;
            case 'last':
                currentPage = totalPages;
                break;
        }

        displayPage(currentPage);
    }

    function changePageSize() {
        rowsPerPage = parseInt(document.getElementById('pageSize').value);
        currentPage = 1;
        displayPage(currentPage);
    }

    function updatePagination() {
        displayPage(currentPage);
    }

    // Enhanced search functionality with pagination
    function searchTable() {
        const input = document.getElementById('searchInput');
        const filter = input.value.toUpperCase();

        filteredRows = allRows.filter(row => {
            const tds = row.getElementsByTagName('td');
            // Search in User ID (index 1) and Name (index 2)
            for (let j = 1; j < 3; j++) {
                const td = tds[j];
                if (td) {
                    const txtValue = td.textContent || td.innerText;
                    if (txtValue.toUpperCase().indexOf(filter) > -1) {
                        return true;
                    }
                }
            }
            return false;
        });

        currentPage = 1;
        displayPage(currentPage);
    }

    // Export to PDF
    async function exportToPDF() {
        const exportBtn = document.getElementById('exportPdfBtn');
        const originalText = exportBtn.innerHTML;

        exportBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Generating PDF...';
        exportBtn.disabled = true;

        try {
            const pdfContent = createPdfContent();

            const opt = {
                margin: [15, 15, 15, 15],
                filename: 'Chat_History_Report_' + new Date().toISOString().split('T')[0] + '.pdf',
                image: { type: 'jpeg', quality: 0.98 },
                html2canvas: {
                    scale: 2,
                    useCORS: true,
                    letterRendering: true
                },
                jsPDF: {
                    unit: 'mm',
                    format: 'a4',
                    orientation: 'portrait'
                },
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
    }

    function createPdfContent() {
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
        wrapper.style.fontFamily = 'Arial, sans-serif';
        wrapper.style.padding = '50px 80px';
        wrapper.style.background = 'white';
        wrapper.style.color = '#000000';

        // Header
        const header = document.createElement('div');
        header.style.textAlign = 'center';
        header.style.marginBottom = '30px';
        header.style.paddingBottom = '25px';
        header.style.borderBottom = '3px solid #7b8fe8';

        const title = document.createElement('h1');
        title.textContent = 'Chat History Report';
        title.style.color = '#333333';
        title.style.fontWeight = 'bold';
        title.style.margin = '0 0 15px 0';
        title.style.fontSize = '28px';
        title.style.background = 'none';
        title.style.webkitTextFillColor = 'initial';
        header.appendChild(title);

        const generatedText = document.createElement('p');
        generatedText.textContent = `Generated on: ${currentDate} at ${currentTime}`;
        generatedText.style.color = '#888888';
        generatedText.style.margin = '8px 0';
        generatedText.style.fontSize = '13px';
        header.appendChild(generatedText);

        const totalText = document.createElement('p');
        totalText.textContent = `Total Users: ${filteredRows.length}`;
        totalText.style.color = '#888888';
        totalText.style.margin = '8px 0';
        totalText.style.fontSize = '13px';
        header.appendChild(totalText);

        wrapper.appendChild(header);

        // Table
        const pdfTable = document.createElement('table');
        pdfTable.style.width = '100%';
        pdfTable.style.borderCollapse = 'separate';
        pdfTable.style.borderSpacing = '0';
        pdfTable.style.marginTop = '20px';
        pdfTable.style.borderRadius = '8px';
        pdfTable.style.overflow = 'hidden';
        pdfTable.style.border = 'none';

        // Table Header
        const thead = document.createElement('thead');
        const headerRow = document.createElement('tr');
        const headers = ['#', 'User ID', 'Name'];

        headers.forEach((headerText, index) => {
            const th = document.createElement('th');
            th.textContent = headerText;
            th.style.background = '#7b8fe8';
            th.style.color = '#ffffff';
            th.style.fontWeight = 'bold';
            th.style.padding = '15px 20px';
            th.style.textAlign = 'left';
            th.style.border = 'none';
            th.style.fontSize = '13px';

            if (index === 0) {
                th.style.borderTopLeftRadius = '8px';
            }
            if (index === headers.length - 1) {
                th.style.borderTopRightRadius = '8px';
            }

            headerRow.appendChild(th);
        });
        thead.appendChild(headerRow);
        pdfTable.appendChild(thead);

        // Table Body
        const tbody = document.createElement('tbody');
        filteredRows.forEach((row, index) => {
            const cells = row.querySelectorAll('td');
            const tr = document.createElement('tr');

            // Alternating row colors
            if (index % 2 === 0) {
                tr.style.backgroundColor = '#f5f7ff';
            } else {
                tr.style.backgroundColor = '#ffffff';
            }

            // Only include first 3 columns (skip Action column)
            for (let cellIdx = 0; cellIdx < 3; cellIdx++) {
                const cell = cells[cellIdx];
                const td = document.createElement('td');
                td.textContent = cell.textContent.trim();
                td.style.padding = '12px 20px';
                td.style.color = '#333333';
                td.style.fontSize = '12px';
                td.style.borderBottom = '1px solid #e8e8e8';
                td.style.borderLeft = 'none';
                td.style.borderRight = 'none';

                // Last row no border
                if (index === filteredRows.length - 1) {
                    td.style.borderBottom = 'none';
                    if (cellIdx === 0) {
                        td.style.borderBottomLeftRadius = '8px';
                    }
                    if (cellIdx === 2) {
                        td.style.borderBottomRightRadius = '8px';
                    }
                }

                tr.appendChild(td);
            }

            tbody.appendChild(tr);
        });
        pdfTable.appendChild(tbody);

        wrapper.appendChild(pdfTable);

        // Footer
        const footer = document.createElement('div');
        footer.style.marginTop = '50px';
        footer.style.textAlign = 'center';
        footer.style.color = '#bbbbbb';
        footer.style.fontSize = '11px';
        footer.style.lineHeight = '1.8';

        const year = now.getFullYear();

        const footerLine1 = document.createElement('p');
        footerLine1.textContent = 'This report was automatically generated by the Chatbot Admin System';
        footerLine1.style.margin = '6px 0';
        footer.appendChild(footerLine1);

        const footerLine2 = document.createElement('p');
        footerLine2.textContent = `© ${year} All Rights Reserved`;
        footerLine2.style.margin = '6px 0';
        footer.appendChild(footerLine2);

        const footerLine3 = document.createElement('p');
        footerLine3.textContent = 'Note: Chat conversation details are not included in this summary report.';
        footerLine3.style.margin = '6px 0';
        footerLine3.style.fontStyle = 'italic';
        footer.appendChild(footerLine3);

        wrapper.appendChild(footer);

        return wrapper;
    }
</script>

</body>
</html>