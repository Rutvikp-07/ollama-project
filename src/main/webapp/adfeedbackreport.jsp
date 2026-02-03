<%@ page import="com.services.feedbackservices" %>
<%@ page import="com.configuration.jdbcconnection" %>
<%@ page import="java.util.List" %>
<%@ page import="com.models.feedback" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>User Feedback Report</title>

  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>

  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body, html {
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
      max-width: 1400px;
      margin: 0 auto;
      background: rgba(255, 255, 255, 0.95);
      backdrop-filter: blur(20px);
      padding: 40px;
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

    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
      gap: 20px;
      margin-bottom: 30px;
    }

    .stats-card {
      background: white;
      border: 2px solid #e0e7ff;
      border-radius: 16px;
      padding: 24px;
      text-align: center;
      position: relative;
      overflow: hidden;
      transition: all 0.3s;
    }

    .stats-card:hover {
      transform: translateY(-4px);
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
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
      font-size: 2.5rem;
      font-weight: 800;
      background: linear-gradient(135deg, #10b981, #3b82f6);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      margin-bottom: 8px;
    }

    .stats-card .label {
      font-size: 0.95rem;
      color: #64748b;
      font-weight: 600;
    }

    .control-bar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 15px;
      margin-bottom: 30px;
      flex-wrap: wrap;
    }

    .search-box {
      position: relative;
      flex: 1;
      min-width: 280px;
      max-width: 500px;
    }

    .search-box input {
      width: 100%;
      padding: 14px 50px 14px 22px;
      border-radius: 12px;
      border: 2px solid #e2e8f0;
      background: white;
      color: #334155;
      font-size: 0.95rem;
      transition: all 0.3s;
      font-weight: 500;
    }

    .search-box input::placeholder {
      color: #94a3b8;
    }

    .search-box input:focus {
      outline: none;
      border-color: #3b82f6;
      background: #f8fafc;
      box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.1);
    }

    .search-box i {
      position: absolute;
      right: 18px;
      top: 50%;
      transform: translateY(-50%);
      color: #94a3b8;
      font-size: 18px;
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

    .feedback-container {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(480px, 1fr));
      gap: 20px;
      margin-bottom: 30px;
    }

    .feedback-card {
      background: white;
      border-radius: 16px;
      padding: 24px;
      border: 2px solid #e0e7ff;
      transition: all 0.3s;
      position: relative;
      overflow: hidden;
      display: flex;
      flex-direction: column;
    }

    .feedback-card::before {
      content: '';
      position: absolute;
      left: 0;
      top: 0;
      bottom: 0;
      width: 5px;
      background: linear-gradient(180deg, #10b981, #3b82f6);
    }

    .feedback-card:hover {
      transform: translateY(-4px);
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    }

    .feedback-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      margin-bottom: 16px;
      padding-bottom: 12px;
      border-bottom: 2px solid #f1f5f9;
    }

    .feedback-id {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      background: linear-gradient(135deg, #dbeafe, #e0e7ff);
      padding: 6px 12px;
      border-radius: 8px;
      font-weight: 700;
      color: #1e40af;
      font-size: 0.85rem;
    }

    .rating-display {
      display: flex;
      flex-direction: column;
      align-items: flex-end;
      gap: 4px;
    }

    .rating-stars {
      color: #fbbf24;
      font-size: 1.2rem;
      letter-spacing: 2px;
    }

    .rating-number {
      background: #fef3c7;
      color: #92400e;
      padding: 4px 10px;
      border-radius: 6px;
      font-weight: 700;
      font-size: 0.8rem;
    }

    .feedback-user {
      margin-bottom: 16px;
    }

    .user-name {
      display: flex;
      align-items: center;
      gap: 8px;
      font-weight: 700;
      color: #1e40af;
      font-size: 1.05rem;
      margin-bottom: 6px;
    }

    .user-email {
      display: flex;
      align-items: center;
      gap: 8px;
      color: #64748b;
      font-size: 0.9rem;
    }

    .feedback-message {
      background: #f8fafc;
      padding: 16px;
      border-radius: 10px;
      color: #334155;
      line-height: 1.7;
      font-size: 0.93rem;
      border-left: 3px solid #3b82f6;
      flex-grow: 1;
    }

    .feedback-label {
      display: flex;
      align-items: center;
      gap: 8px;
      font-weight: 700;
      color: #10b981;
      font-size: 0.88rem;
      margin-bottom: 10px;
    }

    .pagination {
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 10px;
      margin-top: 30px;
      flex-wrap: wrap;
    }

    .pagination button {
      padding: 12px 18px;
      border-radius: 10px;
      border: 2px solid #e2e8f0;
      background: white;
      color: #475569;
      cursor: pointer;
      transition: all 0.3s;
      font-weight: 600;
      font-size: 0.9rem;
      min-width: 44px;
    }

    .pagination button:hover:not(:disabled) {
      background: #f8fafc;
      border-color: #3b82f6;
      color: #3b82f6;
      transform: translateY(-2px);
    }

    .pagination button:disabled {
      opacity: 0.4;
      cursor: not-allowed;
    }

    .pagination button.active {
      background: linear-gradient(135deg, #10b981, #3b82f6);
      border-color: transparent;
      color: white;
      box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
    }

    .pagination span {
      color: #64748b;
      font-size: 0.9rem;
      font-weight: 600;
      padding: 0 10px;
    }

    .empty-state {
      text-align: center;
      padding: 80px 20px;
      color: #94a3b8;
      grid-column: 1 / -1;
    }

    .empty-state i {
      font-size: 5rem;
      margin-bottom: 24px;
      opacity: 0.3;
      color: #cbd5e1;
    }

    .empty-state p {
      font-size: 1.2rem;
      font-weight: 600;
    }

    @media (max-width: 1200px) {
      .feedback-container {
        grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
      }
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

      .stats-grid {
        grid-template-columns: 1fr;
      }

      .control-bar {
        flex-direction: column;
        align-items: stretch;
      }

      .search-box {
        max-width: 100%;
      }

      .export-btn {
        width: 100%;
        justify-content: center;
      }

      .feedback-container {
        grid-template-columns: 1fr;
      }

      .feedback-header {
        flex-direction: column;
        gap: 12px;
      }

      .rating-display {
        align-items: flex-start;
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
        <i class="fas fa-chart-bar"></i>
        User Feedback Report
      </h2>
      <p>Comprehensive analysis of user feedback, ratings, and satisfaction metrics</p>
    </div>

    <div class="stats-grid">
      <div class="stats-card">
        <div class="icon"><i class="fas fa-comments"></i></div>
        <div class="number" id="totalCount">0</div>
        <div class="label">Total Feedback</div>
      </div>
      <div class="stats-card">
        <div class="icon"><i class="fas fa-star"></i></div>
        <div class="number" id="avgRating">0.0</div>
        <div class="label">Average Rating</div>
      </div>
      <div class="stats-card">
        <div class="icon"><i class="fas fa-filter"></i></div>
        <div class="number" id="filteredCount">0</div>
        <div class="label">Showing Results</div>
      </div>
      <div class="stats-card">
        <div class="icon"><i class="fas fa-percentage"></i></div>
        <div class="number" id="satisfactionRate">0%</div>
        <div class="label">Satisfaction Rate</div>
      </div>
    </div>

    <div class="control-bar">
      <div class="search-box">
        <input type="text" id="searchInput" placeholder="Search by name, email, rating, or feedback...">
        <i class="fas fa-search"></i>
      </div>
      <button class="export-btn" id="exportPdfBtn">
        <i class="fas fa-file-pdf"></i>
        Export PDF Report
      </button>
    </div>

    <div class="feedback-container" id="feedbackContainer">
      <%
        try {
          feedbackservices fs = new feedbackservices(jdbcconnection.getConnection());
          List<feedback> feedbackList = fs.allrecords();

          if (feedbackList.isEmpty()) {
      %>
      <div class="empty-state">
        <i class="fas fa-inbox"></i>
        <p>No feedback records found</p>
      </div>
      <%
      } else {
        for (feedback f : feedbackList) {
          int rating = 0;
          try {
            rating = Integer.parseInt(f.getRating());
          } catch (NumberFormatException nfe) {
            rating = 0;
          }

          String feedbackMsg = f.getMsg() == null ? "" : f.getMsg().replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", " ").replace("\r", "");
          String name = f.getName() == null ? "" : f.getName().replace("\\", "\\\\").replace("\"", "\\\"");
          String email = f.getEmail() == null ? "" : f.getEmail().replace("\\", "\\\\").replace("\"", "\\\"");
      %>
      <div class="feedback-card feedback-row"
           data-id="<%= f.getId() %>"
           data-name="<%= name %>"
           data-email="<%= email %>"
           data-rating="<%= rating %>"
           data-feedback="<%= feedbackMsg %>">

        <div class="feedback-header">
          <div class="feedback-id">
            <i class="fas fa-hashtag"></i>
            ID <%= f.getId() %>
          </div>
          <div class="rating-display">
            <div class="rating-stars">
              <%
                for(int i = 0; i < 5; i++) {
                  if(i < rating) {
                    System.out.println("★");;
                  } else {
                    System.out.println("☆");;
                  }
                }
              %>
            </div>
            <div class="rating-number"><%= rating %>/5</div>
          </div>
        </div>

        <div class="feedback-user">
          <div class="user-name">
            <i class="fas fa-user"></i>
            <%= f.getName() %>
          </div>
          <div class="user-email">
            <i class="fas fa-envelope"></i>
            <%= f.getEmail() %>
          </div>
        </div>

        <div>
          <div class="feedback-label">
            <i class="fas fa-comment-dots"></i>
            Feedback Message
          </div>
          <div class="feedback-message">
            <%= f.getMsg() %>
          </div>
        </div>
      </div>
      <%
          }
        }
      } catch (Exception e) {
      %>
      <div class="empty-state">
        <i class="fas fa-exclamation-triangle" style="color: #ef4444;"></i>
        <p style="color: #ef4444;">Error loading feedback records</p>
      </div>
      <%
          e.printStackTrace();
        }
      %>
    </div>

    <div class="pagination" id="pagination"></div>

  </div>
</div>

<script>
  let currentPage = 1;
  const rowsPerPage = 9; // Changed to 9 for better grid layout (3x3)
  let allRows = [];
  let filteredRows = [];

  function initTable() {
    allRows = Array.from(document.querySelectorAll('.feedback-row'));
    filteredRows = [...allRows];
    updateStats();
    renderTable();
  }

  function updateStats() {
    document.getElementById('totalCount').textContent = allRows.length;

    let totalRating = 0;
    let highRatings = 0;

    allRows.forEach(row => {
      const rating = parseInt(row.dataset.rating) || 0;
      totalRating += rating;
      if (rating >= 4) highRatings++;
    });

    const avgRating = allRows.length > 0 ? (totalRating / allRows.length).toFixed(1) : '0.0';
    const satisfactionRate = allRows.length > 0 ? Math.round((highRatings / allRows.length) * 100) : 0;

    document.getElementById('avgRating').textContent = avgRating;
    document.getElementById('satisfactionRate').textContent = satisfactionRate + '%';
    document.getElementById('filteredCount').textContent = filteredRows.length;
  }

  function renderTable() {
    const container = document.getElementById('feedbackContainer');
    container.innerHTML = '';

    const start = (currentPage - 1) * rowsPerPage;
    const end = start + rowsPerPage;
    const pageRows = filteredRows.slice(start, end);

    if (pageRows.length === 0) {
      container.innerHTML = '<div class="empty-state"><i class="fas fa-search"></i><p>No feedback found matching your search</p></div>';
    } else {
      pageRows.forEach(row => container.appendChild(row.cloneNode(true)));
    }

    renderPagination();
  }

  function renderPagination() {
    const pagination = document.getElementById('pagination');
    pagination.innerHTML = '';

    const totalPages = Math.ceil(filteredRows.length / rowsPerPage);
    if (totalPages === 0) return;

    const prevBtn = document.createElement('button');
    prevBtn.innerHTML = '<i class="fas fa-chevron-left"></i>';
    prevBtn.disabled = currentPage === 1;
    prevBtn.onclick = () => {
      if (currentPage > 1) {
        currentPage--;
        renderTable();
        window.scrollTo({ top: 0, behavior: 'smooth' });
      }
    };
    pagination.appendChild(prevBtn);

    const maxButtons = 5;
    let startPage = Math.max(1, currentPage - Math.floor(maxButtons / 2));
    let endPage = Math.min(totalPages, startPage + maxButtons - 1);

    if (endPage - startPage < maxButtons - 1) {
      startPage = Math.max(1, endPage - maxButtons + 1);
    }

    for (let i = startPage; i <= endPage; i++) {
      const pageBtn = document.createElement('button');
      pageBtn.textContent = i;
      pageBtn.className = i === currentPage ? 'active' : '';
      pageBtn.onclick = () => {
        currentPage = i;
        renderTable();
        window.scrollTo({ top: 0, behavior: 'smooth' });
      };
      pagination.appendChild(pageBtn);
    }

    const nextBtn = document.createElement('button');
    nextBtn.innerHTML = '<i class="fas fa-chevron-right"></i>';
    nextBtn.disabled = currentPage === totalPages;
    nextBtn.onclick = () => {
      if (currentPage < totalPages) {
        currentPage++;
        renderTable();
        window.scrollTo({ top: 0, behavior: 'smooth' });
      }
    };
    pagination.appendChild(nextBtn);

    const pageInfo = document.createElement('span');
    pageInfo.textContent = 'Page ' + currentPage + ' of ' + totalPages;
    pagination.appendChild(pageInfo);
  }

  document.getElementById('searchInput').addEventListener('input', (e) => {
    const searchTerm = e.target.value.toLowerCase();
    filteredRows = allRows.filter(row => {
      const name = row.dataset.name.toLowerCase();
      const email = row.dataset.email.toLowerCase();
      const feedback = row.dataset.feedback.toLowerCase();
      const rating = row.dataset.rating;
      return name.includes(searchTerm) || email.includes(searchTerm) ||
              feedback.includes(searchTerm) || rating.includes(searchTerm);
    });
    currentPage = 1;
    updateStats();
    renderTable();
  });

  document.getElementById('exportPdfBtn').addEventListener('click', async function() {
    const exportBtn = this;
    const originalText = exportBtn.innerHTML;

    exportBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Generating PDF...';
    exportBtn.disabled = true;

    try {
      const pdfContent = createPdfContent();

      const opt = {
        margin: [15, 15, 15, 15],
        filename: 'User_Feedback_Report_' + new Date().toISOString().split('T')[0] + '.pdf',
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

  function createPdfContent() {
    const now = new Date();
    const currentDate = now.toLocaleDateString('en-US', { year: 'numeric', month: 'long', day: 'numeric' });
    const currentTime = now.toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit', hour12: true });

    const wrapper = document.createElement('div');
    wrapper.style.cssText = 'font-family: Arial, sans-serif; padding: 50px 60px; background: white; color: #000000;';

    // Header
    const header = document.createElement('div');
    header.style.cssText = 'text-align: center; margin-bottom: 30px; padding-bottom: 25px; border-bottom: 3px solid #7b8fe8;';

    const title = document.createElement('h1');
    title.textContent = 'User Feedback Report';
    title.style.cssText = 'color: #333333; font-weight: bold; margin: 0 0 15px 0; font-size: 28px;';
    header.appendChild(title);

    const genText = document.createElement('p');
    genText.textContent = 'Generated on: ' + currentDate + ' at ' + currentTime;
    genText.style.cssText = 'color: #888888; margin: 8px 0; font-size: 13px;';
    header.appendChild(genText);

    const totalText = document.createElement('p');
    totalText.textContent = 'Total Feedback Entries: ' + filteredRows.length;
    totalText.style.cssText = 'color: #888888; margin: 8px 0; font-size: 13px;';
    header.appendChild(totalText);

    // Calculate stats
    let totalRating = 0;
    let highRatings = 0;
    filteredRows.forEach(row => {
      const rating = parseInt(row.dataset.rating) || 0;
      totalRating += rating;
      if (rating >= 4) highRatings++;
    });
    const avgRating = filteredRows.length > 0 ? (totalRating / filteredRows.length).toFixed(1) : '0.0';
    const satisfactionRate = filteredRows.length > 0 ? Math.round((highRatings / filteredRows.length) * 100) : 0;

    const statsText = document.createElement('p');
    statsText.textContent = 'Average Rating: ' + avgRating + '/5 | Satisfaction Rate: ' + satisfactionRate + '%';
    statsText.style.cssText = 'color: #888888; margin: 8px 0; font-size: 13px; font-weight: 600;';
    header.appendChild(statsText);

    wrapper.appendChild(header);

    // Feedback Section
    const feedbackSection = document.createElement('div');
    feedbackSection.style.marginTop = '20px';

    const sectionTitle = document.createElement('h2');
    sectionTitle.textContent = 'Detailed Feedback Records';
    sectionTitle.style.cssText = 'color: #1e40af; font-size: 18px; margin: 0 0 15px 0; padding-bottom: 10px; border-bottom: 2px solid #3b82f6;';
    feedbackSection.appendChild(sectionTitle);

    if (filteredRows.length === 0) {
      const emptyMsg = document.createElement('p');
      emptyMsg.textContent = 'No feedback entries found.';
      emptyMsg.style.cssText = 'text-align: center; color: #94a3b8; padding: 40px 20px;';
      feedbackSection.appendChild(emptyMsg);
    } else {
      filteredRows.forEach((row, index) => {
        const recordDiv = document.createElement('div');
        recordDiv.style.cssText = 'margin-bottom: 20px; padding: 20px; background: ' +
                (index % 2 === 0 ? '#f8fafc' : '#ffffff') +
                '; border-radius: 8px; border-left: 5px solid ' +
                (index % 2 === 0 ? '#3b82f6' : '#10b981') +
                '; box-shadow: 0 2px 4px rgba(0,0,0,0.05); page-break-inside: avoid;';

        const id = row.dataset.id || '';
        const name = row.dataset.name || '';
        const email = row.dataset.email || '';
        const rating = parseInt(row.dataset.rating) || 0;
        const feedback = row.dataset.feedback || '';

        const stars = '★'.repeat(rating) + '☆'.repeat(5 - rating);

        recordDiv.innerHTML =
                '<div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px; padding-bottom: 12px; border-bottom: 2px solid #e2e8f0;">' +
                '<strong style="color: #1e40af; font-size: 14px;">ID: ' + id + '</strong>' +
                '<div style="text-align: right;">' +
                '<div style="color: #f59e0b; font-size: 14px; letter-spacing: 1px; margin-bottom: 4px;">' + stars + '</div>' +
                '<span style="background: #fef3c7; color: #92400e; padding: 4px 8px; border-radius: 4px; font-weight: bold; font-size: 11px;">' + rating + '/5</span>' +
                '</div>' +
                '</div>' +
                '<div style="margin-bottom: 12px;">' +
                '<div style="display: flex; align-items: center; gap: 8px; margin-bottom: 6px;">' +
                '<strong style="color: #1e40af; font-size: 12px;">Name:</strong>' +
                '<span style="color: #334155; font-size: 12px;">' + name + '</span>' +
                '</div>' +
                '<div style="display: flex; align-items: center; gap: 8px;">' +
                '<strong style="color: #1e40af; font-size: 12px;">Email:</strong>' +
                '<span style="color: #334155; font-size: 12px;">' + email + '</span>' +
                '</div>' +
                '</div>' +
                '<div>' +
                '<strong style="color: #10b981; font-size: 12px; display: block; margin-bottom: 8px;">Feedback:</strong>' +
                '<div style="background: #f0fdf4; padding: 12px; border-radius: 6px; font-size: 11px; color: #334155; line-height: 1.6; border-left: 3px solid #10b981;">' +
                feedback +
                '</div>' +
                '</div>';

        feedbackSection.appendChild(recordDiv);
      });
    }

    wrapper.appendChild(feedbackSection);

    // Footer
    const footer = document.createElement('div');
    footer.style.cssText = 'margin-top: 50px; text-align: center; color: #bbbbbb; font-size: 11px; line-height: 1.8;';

    const year = now.getFullYear();

    const line1 = document.createElement('p');
    line1.textContent = 'This report was automatically generated by the Feedback Management System';
    line1.style.margin = '6px 0';
    footer.appendChild(line1);

    const line2 = document.createElement('p');
    line2.textContent = '© ' + year + ' All Rights Reserved';
    line2.style.margin = '6px 0';
    footer.appendChild(line2);

    const line3 = document.createElement('p');
    line3.textContent = 'Note: This report contains all feedback entries matching your current search criteria.';
    line3.style.cssText = 'margin: 6px 0; font-style: italic;';
    footer.appendChild(line3);

    wrapper.appendChild(footer);

    return wrapper;
  }

  window.addEventListener('DOMContentLoaded', initTable);
</script>

</body>
</html>