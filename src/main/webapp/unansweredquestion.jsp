<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
    int uid = Integer.parseInt(request.getParameter("uid"));
    String name = "";

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/chatbot", "root", "root"
        );

        String sql = "SELECT r_fullname FROM registration WHERE r_id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, uid);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            name = rs.getString(1);
        }
        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Unanswered Questions - <%= name %></title>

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
            margin-top: 70px;
            margin-left: 220px;
            padding: 30px;
            min-height: calc(100vh - 70px);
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
            margin: 0 0 12px 0;
            display: inline-flex;
            align-items: center;
            gap: 12px;
        }

        .page-header .user-badge {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: linear-gradient(135deg, #dbeafe, #e0e7ff);
            padding: 12px 24px;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            color: #1e40af;
            margin-top: 10px;
            border: 2px solid #93c5fd;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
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

        .action-bar {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }

        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 14px 26px;
            border-radius: 12px;
            border: 2px solid #e2e8f0;
            background: white;
            color: #475569;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
        }

        .btn-back:hover {
            border-color: #3b82f6;
            color: #3b82f6;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(59, 130, 246, 0.2);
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

        .questions-container {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .question-card {
            background: white;
            border-radius: 16px;
            padding: 24px;
            border: 2px solid #e0e7ff;
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
        }

        .question-card::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            bottom: 0;
            width: 5px;
            background: linear-gradient(180deg, #10b981, #3b82f6);
        }

        .question-card:hover {
            transform: translateX(4px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        }

        .question-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
            padding-bottom: 12px;
            border-bottom: 2px solid #f1f5f9;
        }

        .question-number {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: linear-gradient(135deg, #dbeafe, #e0e7ff);
            padding: 8px 16px;
            border-radius: 8px;
            font-weight: 700;
            color: #1e40af;
            font-size: 0.9rem;
        }

        .question-time {
            display: flex;
            align-items: center;
            gap: 6px;
            color: #64748b;
            font-size: 0.88rem;
            font-weight: 500;
        }

        .question-body {
            margin-bottom: 16px;
        }

        .question-label {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 700;
            color: #1e40af;
            font-size: 0.95rem;
            margin-bottom: 10px;
        }

        .question-text {
            background: #f8fafc;
            padding: 16px;
            border-radius: 10px;
            color: #334155;
            line-height: 1.7;
            font-size: 0.95rem;
            border-left: 3px solid #3b82f6;
        }

        .reply-label {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 700;
            color: #10b981;
            font-size: 0.95rem;
            margin-bottom: 10px;
        }

        .reply-text {
            background: #f0fdf4;
            padding: 16px;
            border-radius: 10px;
            color: #334155;
            line-height: 1.7;
            font-size: 0.95rem;
            border-left: 3px solid #10b981;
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
            font-size: 1.2rem;
            font-weight: 600;
        }

        @media (max-width: 768px) {
            .content {
                margin-left: 0;
                padding: 15px;
                margin-top: 70px;
            }

            .container {
                padding: 20px;
            }

            .page-header h2 {
                font-size: 1.6rem;
            }

            .page-header .user-badge {
                font-size: 1rem;
                padding: 10px 18px;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .question-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }

            .action-bar {
                flex-direction: column;
            }

            .btn-back,
            .export-btn {
                width: 100%;
                justify-content: center;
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
                <i class="fas fa-comments"></i>
                Unanswered Questions
            </h2>
            <div class="user-badge">
                <i class="fas fa-user-circle"></i>
                <%= name %>
            </div>
        </div>

        <%
            int questionCount = 0;
            Connection con2 = null;
            PreparedStatement ps2 = null;
            ResultSet rs2 = null;

            try {
                Class.forName("com.mysql.jdbc.Driver");
                con2 = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/chatbot","root","root"
                );

                String countSql = "SELECT COUNT(*) FROM unanswered_user_chat WHERE user_id=?";
                ps2 = con2.prepareStatement(countSql);
                ps2.setInt(1, uid);
                rs2 = ps2.executeQuery();

                if (rs2.next()) {
                    questionCount = rs2.getInt(1);
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                if (rs2 != null) rs2.close();
                if (ps2 != null) ps2.close();
                if (con2 != null) con2.close();
            }
        %>

        <div class="stats-grid">
            <div class="stats-card">
                <div class="icon"><i class="fas fa-question-circle"></i></div>
                <div class="number"><%= questionCount %></div>
                <div class="label">Total Unanswered Questions</div>
            </div>
        </div>

        <div class="action-bar">
            <a href="unansweredusers.jsp" class="btn-back">
                <i class="fas fa-arrow-left"></i>
                Back to Users
            </a>
            <button class="export-btn" id="exportPdfBtn">
                <i class="fas fa-file-pdf"></i>
                Export PDF Report
            </button>
        </div>

        <div class="questions-container" id="questionsContainer">
            <%
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/chatbot","root","root"
                    );

                    String sql = "SELECT sender, message, created_at FROM unanswered_user_chat WHERE user_id=? ORDER BY created_at DESC";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setInt(1, uid);

                    ResultSet rs = ps.executeQuery();

                    int counter = 1;
                    boolean hasData = false;

                    while(rs.next()) {
                        hasData = true;
                        String sender = rs.getString(1);
                        String message = rs.getString(2);
                        String createdAt = rs.getString(3);
            %>
            <div class="question-card" data-question="<%= sender %>" data-reply="<%= message %>" data-time="<%= createdAt %>">
                <div class="question-header">
                    <div class="question-number">
                        <i class="fas fa-hashtag"></i>
                        Question <%= counter %>
                    </div>
                    <div class="question-time">
                        <i class="fas fa-clock"></i>
                        <%= createdAt %>
                    </div>
                </div>

                <div class="question-body">
                    <div class="question-label">
                        <i class="fas fa-user-comment"></i>
                        User Question
                    </div>
                    <div class="question-text">
                        <%= sender %>
                    </div>
                </div>

                <div>
                    <div class="reply-label">
                        <i class="fas fa-robot"></i>
                        Bot Reply
                    </div>
                    <div class="reply-text">
                        <%= message %>
                    </div>
                </div>
            </div>
            <%
                    counter++;
                }

                if (!hasData) {
            %>
            <div class="empty-state">
                <i class="fas fa-check-circle"></i>
                <p>No unanswered questions found for this user.</p>
            </div>
            <%
                    }

                    rs.close();
                    ps.close();
                    con.close();
                } catch(Exception e) {
                    e.printStackTrace();
                }
            %>
        </div>

        <input type="hidden" id="userName" value="<%= name %>">
        <input type="hidden" id="userId" value="<%= uid %>">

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
            const userName = document.getElementById('userName').value;
            const pdfContent = createPdfContent(allRecords, userName);

            const opt = {
                margin: [15, 15, 15, 15],
                filename: 'Unanswered_Questions_' + userName.replace(/\s+/g, '_') + '_' + new Date().toISOString().split('T')[0] + '.pdf',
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
        const cards = document.querySelectorAll('.question-card[data-question]');
        const data = [];

        cards.forEach(card => {
            data.push({
                question: card.dataset.question || '',
                reply: card.dataset.reply || '',
                time: card.dataset.time || ''
            });
        });

        return data;
    }

    function createPdfContent(records, userName) {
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
        title.textContent = 'Unanswered Questions Report';
        title.style.cssText = 'color: #333333; font-weight: bold; margin: 0 0 15px 0; font-size: 28px;';
        header.appendChild(title);

        const userTitle = document.createElement('h2');
        userTitle.textContent = 'User: ' + userName;
        userTitle.style.cssText = 'color: #3b82f6; font-weight: 600; margin: 10px 0; font-size: 20px;';
        header.appendChild(userTitle);

        const genText = document.createElement('p');
        genText.textContent = 'Generated on: ' + currentDate + ' at ' + currentTime;
        genText.style.cssText = 'color: #888888; margin: 8px 0; font-size: 13px;';
        header.appendChild(genText);

        const totalText = document.createElement('p');
        totalText.textContent = 'Total Questions: ' + records.length;
        totalText.style.cssText = 'color: #888888; margin: 8px 0; font-size: 13px;';
        header.appendChild(totalText);

        wrapper.appendChild(header);

        // Questions Section
        const questionsSection = document.createElement('div');
        questionsSection.style.marginTop = '20px';

        const sectionTitle = document.createElement('h2');
        sectionTitle.textContent = 'Question Details';
        sectionTitle.style.cssText = 'color: #1e40af; font-size: 18px; margin: 0 0 15px 0; padding-bottom: 10px; border-bottom: 2px solid #3b82f6;';
        questionsSection.appendChild(sectionTitle);

        if (records.length === 0) {
            const emptyMsg = document.createElement('p');
            emptyMsg.textContent = 'No unanswered questions found for this user.';
            emptyMsg.style.cssText = 'text-align: center; color: #94a3b8; padding: 40px 20px;';
            questionsSection.appendChild(emptyMsg);
        } else {
            records.forEach((record, index) => {
                const recordDiv = document.createElement('div');
                recordDiv.style.cssText = 'margin-bottom: 20px; padding: 20px; background: ' +
                    (index % 2 === 0 ? '#f8fafc' : '#ffffff') +
                    '; border-radius: 8px; border-left: 5px solid ' +
                    (index % 2 === 0 ? '#3b82f6' : '#10b981') +
                    '; box-shadow: 0 2px 4px rgba(0,0,0,0.05); page-break-inside: avoid;';

                recordDiv.innerHTML =
                    '<div style="display: flex; justify-content: space-between; margin-bottom: 15px; padding-bottom: 12px; border-bottom: 2px solid #e2e8f0;">' +
                    '<strong style="color: #1e40af; font-size: 14px;">Question ' + (index + 1) + '</strong>' +
                    '<span style="color: #64748b; font-size: 11px;">' + record.time + '</span>' +
                    '</div>' +
                    '<div style="margin-bottom: 14px;">' +
                    '<strong style="color: #1e40af; font-size: 12px; display: block; margin-bottom: 8px;">User Question:</strong>' +
                    '<div style="background: #f1f5f9; padding: 12px; border-radius: 6px; font-size: 12px; color: #334155; line-height: 1.6; border-left: 3px solid #3b82f6;">' +
                    record.question +
                    '</div>' +
                    '</div>' +
                    '<div>' +
                    '<strong style="color: #10b981; font-size: 12px; display: block; margin-bottom: 8px;">Bot Reply:</strong>' +
                    '<div style="background: #f0fdf4; padding: 12px; border-radius: 6px; font-size: 12px; color: #334155; line-height: 1.6; border-left: 3px solid #10b981;">' +
                    record.reply +
                    '</div>' +
                    '</div>';

                questionsSection.appendChild(recordDiv);
            });
        }

        wrapper.appendChild(questionsSection);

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
        line3.textContent = 'Note: This report contains all unanswered questions for the specified user.';
        line3.style.cssText = 'margin: 6px 0; font-style: italic;';
        footer.appendChild(line3);

        wrapper.appendChild(footer);

        return wrapper;
    }
</script>

</body>
</html>