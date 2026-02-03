<%@ page import="com.services.proservices" %>
<%@ page import="com.configuration.jdbcconnection" %>
<%@ page import="java.util.List" %>
<%@ page import="com.models.registration" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
  /* Base theme colors & fonts */
  body, table {
    font-family: 'Poppins', sans-serif;
    color: #374151;
    background: linear-gradient(135deg,#fdf2f8,#e0f2fe);
    margin: 0;
  }

  /* Content area adjusted for navbar and sidebar */
  .content {
    margin-top: 56px;
    margin-left: 220px;
    padding: 20px;
    min-height: calc(100vh - 56px);
  }

  .report-container {
    max-width: 1100px;
    margin: 0 auto;
    background: #ffffff;
    padding: 30px;
    border-radius: 1rem;
    box-shadow: 0 6px 20px rgba(0,0,0,0.08);
  }

  h2 {
    text-align: center;
    margin-bottom: 2rem;
    font-weight: 700;
    color: #1e293b;
    font-size: 1.8rem;
  }

  /* Top controls section */
  .controls-section {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 1.5rem;
    gap: 15px;
    flex-wrap: wrap;
  }

  /* Search box styling */
  .search-box {
    position: relative;
    flex: 1;
    min-width: 250px;
    max-width: 400px;
  }

  .search-box input {
    width: 100%;
    padding: 12px 45px 12px 20px;
    border: 2px solid #e5e7eb;
    border-radius: 1rem;
    font-size: 0.95rem;
    font-family: 'Poppins', sans-serif;
    transition: all 0.3s ease;
    box-sizing: border-box;
  }

  .search-box input:focus {
    outline: none;
    border-color: #a5b4fc;
    box-shadow: 0 0 0 3px rgba(165, 180, 252, 0.1);
  }

  .search-icon {
    position: absolute;
    right: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #9ca3af;
    pointer-events: none;
  }

  /* Export button */
  .export-btn {
    padding: 12px 28px;
    font-weight: 600;
    font-size: 0.95rem;
    color: white;
    background: linear-gradient(135deg,#ec4899,#6366f1);
    border: none;
    border-radius: 1rem;
    cursor: pointer;
    transition: all 0.3s ease;
    white-space: nowrap;
  }

  .export-btn:hover {
    background: linear-gradient(135deg,#db2777,#4f46e5);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(99,102,241,0.4);
  }

  .export-btn:disabled {
    opacity: 0.6;
    cursor: not-allowed;
    transform: none;
  }

  /* Results info */
  .results-info {
    color: #6b7280;
    font-size: 0.9rem;
    margin-bottom: 1rem;
  }

  /* Table wrapper for responsiveness */
  .table-wrapper {
    overflow-x: auto;
    border-radius: 1rem;
    margin-bottom: 1.5rem;
  }

  table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
    font-size: 0.95rem;
  }

  thead tr th {
    background: linear-gradient(135deg,#c7d2fe,#fbcfe8);
    color: #374151;
    font-weight: 600;
    padding: 14px 20px;
    text-align: left;
    border-bottom: 2px solid #e5e7eb;
    position: sticky;
    top: 0;
    z-index: 10;
  }

  thead tr th:first-child {
    border-radius: 1rem 0 0 0;
  }

  thead tr th:last-child {
    border-radius: 0 1rem 0 0;
  }

  tbody tr {
    background: #ffffff;
    border-bottom: 1px solid #f3f4f6;
    transition: all 0.2s ease;
  }

  tbody tr:hover {
    background: #f9fafb;
    box-shadow: 0 2px 8px rgba(99,102,241,0.1);
  }

  tbody tr td {
    padding: 16px 20px;
    color: #374151;
  }

  tbody tr.no-results td {
    text-align: center;
    padding: 40px 20px;
    color: #9ca3af;
    font-style: italic;
  }

  /* Pagination controls */
  .pagination {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 10px;
    margin-top: 20px;
  }

  .pagination button {
    padding: 8px 16px;
    border: 2px solid #e5e7eb;
    background: white;
    border-radius: 0.5rem;
    cursor: pointer;
    font-family: 'Poppins', sans-serif;
    font-weight: 500;
    transition: all 0.2s ease;
    color: #374151;
  }

  .pagination button:hover:not(:disabled) {
    border-color: #a5b4fc;
    background: #f9fafb;
  }

  .pagination button:disabled {
    opacity: 0.4;
    cursor: not-allowed;
  }

  .pagination .page-info {
    padding: 8px 16px;
    color: #6b7280;
    font-weight: 500;
  }

  .pagination select {
    padding: 8px 12px;
    border: 2px solid #e5e7eb;
    border-radius: 0.5rem;
    font-family: 'Poppins', sans-serif;
    cursor: pointer;
    background: white;
  }

  /* Responsive adjustments */
  @media (max-width: 768px) {
    .content {
      margin-left: 0;
      padding: 15px;
    }

    .report-container {
      padding: 20px;
    }

    .controls-section {
      flex-direction: column;
      align-items: stretch;
    }

    .search-box {
      max-width: 100%;
    }

    table {
      font-size: 0.85rem;
    }

    thead tr th, tbody tr td {
      padding: 10px 12px;
    }
  }
</style>

<!-- Include Navbar -->
<jsp:include page="adminNav.jsp" />

<div class="content">
  <div class="report-container">
    <h2>Registered Users Report</h2>

    <!-- Controls Section -->
    <div class="controls-section">
      <div class="search-box">
        <input
                type="text"
                id="searchInput"
                placeholder="Search by name, email, or phone..."
                autocomplete="off"
        />
        <svg class="search-icon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="11" cy="11" r="8"></circle>
          <path d="m21 21-4.35-4.35"></path>
        </svg>
      </div>
      <button class="export-btn" id="exportPdfBtn">
        📄 Export as PDF
      </button>
    </div>

    <!-- Results info -->
    <div class="results-info" id="resultsInfo">
      Showing <span id="showingCount">0</span> of <span id="totalCount">0</span> users
    </div>

    <!-- Table -->
    <div class="table-wrapper">
      <table id="usersTable" aria-label="Registered users table">
        <thead>
        <tr>
          <th>ID</th>
          <th>Full Name</th>
          <th>Email</th>
          <th>Phone Number</th>
        </tr>
        </thead>
        <tbody id="tableBody">
        <%
          try {
            proservices ps = new proservices(jdbcconnection.getConnection());
            List<registration> users = ps.allrecords();
            if (users != null && !users.isEmpty()) {
              for (registration user : users) {
        %>
        <tr data-name="<%= user.getFname() %>"
            data-email="<%= user.getEmail() %>"
            data-phone="<%= user.getMob() %>">
          <td><%= user.getId() %></td>
          <td><%= user.getFname() %></td>
          <td><%= user.getEmail() %></td>
          <td><%= user.getMob() %></td>
        </tr>
        <%
          }
        } else {
        %>
        <tr class="no-results">
          <td colspan="4">No users found.</td>
        </tr>
        <%
          }
        } catch (Exception e) {
        %>
        <tr class="no-results">
          <td colspan="4" style="color: #ef4444; font-weight: 600;">Error loading users.</td>
        </tr>
        <%
            e.printStackTrace();
          }
        %>
        </tbody>
      </table>
    </div>

    <!-- Pagination Controls -->
    <div class="pagination">
      <button id="firstBtn" title="First page">⏮</button>
      <button id="prevBtn" title="Previous page">◀</button>
      <span class="page-info">
        Page <span id="currentPage">1</span> of <span id="totalPages">1</span>
      </span>
      <button id="nextBtn" title="Next page">▶</button>
      <button id="lastBtn" title="Last page">⏭</button>
      <select id="rowsPerPage" title="Rows per page">
        <option value="10">10 per page</option>
        <option value="25" selected>25 per page</option>
        <option value="50">50 per page</option>
        <option value="100">100 per page</option>
      </select>
    </div>
  </div>
</div>

<!-- html2pdf.js CDN -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>

<script>
  // Global variables
  let allRows = [];
  let filteredRows = [];
  let currentPage = 1;
  let rowsPerPage = 25;

  // Initialize on page load
  document.addEventListener('DOMContentLoaded', function() {
    initializeTable();
    setupEventListeners();
  });

  function initializeTable() {
    const tbody = document.getElementById('tableBody');
    allRows = Array.from(tbody.querySelectorAll('tr')).filter(row => !row.classList.contains('no-results'));
    filteredRows = [...allRows];
    updateDisplay();
  }

  function setupEventListeners() {
    // Search functionality
    document.getElementById('searchInput').addEventListener('input', function(e) {
      const searchTerm = e.target.value.toLowerCase().trim();

      if (searchTerm === '') {
        filteredRows = [...allRows];
      } else {
        filteredRows = allRows.filter(row => {
          const name = row.dataset.name.toLowerCase();
          const email = row.dataset.email.toLowerCase();
          const phone = row.dataset.phone.toLowerCase();
          return name.includes(searchTerm) || email.includes(searchTerm) || phone.includes(searchTerm);
        });
      }

      currentPage = 1;
      updateDisplay();
    });

    // Pagination controls
    document.getElementById('firstBtn').addEventListener('click', () => {
      currentPage = 1;
      updateDisplay();
    });

    document.getElementById('prevBtn').addEventListener('click', () => {
      if (currentPage > 1) {
        currentPage--;
        updateDisplay();
      }
    });

    document.getElementById('nextBtn').addEventListener('click', () => {
      const totalPages = Math.ceil(filteredRows.length / rowsPerPage);
      if (currentPage < totalPages) {
        currentPage++;
        updateDisplay();
      }
    });

    document.getElementById('lastBtn').addEventListener('click', () => {
      currentPage = Math.ceil(filteredRows.length / rowsPerPage);
      updateDisplay();
    });

    document.getElementById('rowsPerPage').addEventListener('change', function(e) {
      rowsPerPage = parseInt(e.target.value);
      currentPage = 1;
      updateDisplay();
    });

    // PDF Export
    document.getElementById('exportPdfBtn').addEventListener('click', exportToPDF);
  }

  function updateDisplay() {
    const tbody = document.getElementById('tableBody');
    const totalPages = Math.ceil(filteredRows.length / rowsPerPage) || 1;

    // Ensure current page is valid
    if (currentPage > totalPages) {
      currentPage = totalPages;
    }

    // Calculate which rows to show
    const startIdx = (currentPage - 1) * rowsPerPage;
    const endIdx = startIdx + rowsPerPage;
    const rowsToShow = filteredRows.slice(startIdx, endIdx);

    // Clear tbody
    tbody.innerHTML = '';

    // Add filtered rows
    if (rowsToShow.length === 0) {
      tbody.innerHTML = '<tr class="no-results"><td colspan="4">No matching users found.</td></tr>';
    } else {
      rowsToShow.forEach(row => tbody.appendChild(row.cloneNode(true)));
    }

    // Update pagination info
    document.getElementById('currentPage').textContent = currentPage;
    document.getElementById('totalPages').textContent = totalPages;
    document.getElementById('showingCount').textContent = rowsToShow.length;
    document.getElementById('totalCount').textContent = allRows.length;

    // Update button states
    document.getElementById('firstBtn').disabled = currentPage === 1;
    document.getElementById('prevBtn').disabled = currentPage === 1;
    document.getElementById('nextBtn').disabled = currentPage === totalPages;
    document.getElementById('lastBtn').disabled = currentPage === totalPages;
  }

  async function exportToPDF() {
    const exportBtn = document.getElementById('exportPdfBtn');
    const originalText = exportBtn.innerHTML;

    exportBtn.innerHTML = '⏳ Generating PDF...';
    exportBtn.disabled = true;

    try {
      const pdfContent = createPdfContent();

      const opt = {
        margin: [15, 15, 15, 15],
        filename: 'Student_Registration_Report_' + new Date().toISOString().split('T')[0] + '.pdf',
        image: { type: 'jpeg', quality: 0.98 },
        html2canvas: {
          scale: 2,
          useCORS: true,
          letterRendering: true
        },
        jsPDF: {
          unit: 'mm',
          format: 'a4',
          orientation: 'landscape'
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
    title.textContent = 'Student Registration Report';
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
    totalText.textContent = `Total Students: ${filteredRows.length}`;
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
    const headers = ['ID', 'Full Name', 'Email', 'Phone Number'];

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

      cells.forEach((cell, cellIndex) => {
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
          if (cellIndex === 0) {
            td.style.borderBottomLeftRadius = '8px';
          }
          if (cellIndex === cells.length - 1) {
            td.style.borderBottomRightRadius = '8px';
          }
        }

        tr.appendChild(td);
      });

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
    footerLine3.textContent = 'Note: Password information has been excluded from this report for security purposes.';
    footerLine3.style.margin = '6px 0';
    footerLine3.style.fontStyle = 'italic';
    footer.appendChild(footerLine3);

    wrapper.appendChild(footer);

    return wrapper;
  }
</script>