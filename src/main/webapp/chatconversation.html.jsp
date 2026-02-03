<%@ page import="java.util.List" %>
<%@ page import="com.models.ChatMessage" %>
<%@ page import="com.services.ChatService" %>
<%@ page import="com.configuration.jdbcconnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Chat Conversation</title>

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

        .container {
            max-width: 900px;
            margin: 0 auto;
            padding: 20px 0;
        }

        .header-section {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 25px 30px;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .header-info h1 {
            margin: 0 0 8px 0;
            font-size: 1.8rem;
            font-weight: 700;
            background: linear-gradient(135deg, #10b981 0%, #3b82f6 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .header-info p {
            margin: 0;
            color: #64748b;
            font-size: 0.95rem;
        }

        .user-badge {
            background: #dbeafe;
            color: #1e40af;
            padding: 4px 12px;
            border-radius: 6px;
            font-weight: 600;
            display: inline-block;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn-action {
            padding: 10px 20px;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 0.9rem;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
        }

        .btn-export {
            background: linear-gradient(135deg, #10b981, #06b6d4);
            color: white;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
        }

        .btn-export:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(16, 185, 129, 0.4);
        }

        .btn-export:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .btn-back {
            background: white;
            color: #475569;
            border: 2px solid #e2e8f0;
        }

        .btn-back:hover {
            background: #f8fafc;
            border-color: #cbd5e1;
            color: #334155;
        }

        .chat-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
            padding: 30px;
            margin-bottom: 25px;
        }

        .chat-box {
            max-height: 65vh;
            overflow-y: auto;
            padding-right: 10px;
        }

        /* Custom Scrollbar */
        .chat-box::-webkit-scrollbar {
            width: 8px;
        }

        .chat-box::-webkit-scrollbar-track {
            background: #f1f5f9;
            border-radius: 10px;
        }

        .chat-box::-webkit-scrollbar-thumb {
            background: #cbd5e1;
            border-radius: 10px;
        }

        .chat-box::-webkit-scrollbar-thumb:hover {
            background: #94a3b8;
        }

        .message-wrapper {
            display: flex;
            flex-direction: column;
            margin-bottom: 20px;
        }

        .message-wrapper.user {
            align-items: flex-end;
        }

        .message-wrapper.bot {
            align-items: flex-start;
        }

        .message {
            max-width: 70%;
            padding: 12px 16px;
            border-radius: 12px;
            font-size: 0.95rem;
            line-height: 1.5;
            word-wrap: break-word;
            position: relative;
        }

        .message.user-msg {
            background: linear-gradient(135deg, #dbeafe, #bfdbfe);
            color: #1e3a8a;
            border-bottom-right-radius: 4px;
        }

        .message.bot-msg {
            background: linear-gradient(135deg, #d1fae5, #a7f3d0);
            color: #065f46;
            border-bottom-left-radius: 4px;
        }

        .message-meta {
            font-size: 0.75rem;
            color: #94a3b8;
            margin-top: 4px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .message-wrapper.user .message-meta {
            justify-content: flex-end;
        }

        .sender-name {
            font-weight: 600;
            color: #64748b;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #94a3b8;
        }

        .empty-state i {
            font-size: 4rem;
            margin-bottom: 20px;
            opacity: 0.3;
        }

        .empty-state p {
            font-size: 1.1rem;
            margin: 0;
        }

        .message-count {
            text-align: center;
            padding: 15px;
            background: #f8fafc;
            border-radius: 10px;
            margin-bottom: 20px;
            color: #64748b;
            font-size: 0.9rem;
            font-weight: 500;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .content {
                margin-left: 0;
                padding: 15px;
            }

            .header-section {
                padding: 20px;
            }

            .header-info h1 {
                font-size: 1.5rem;
            }

            .action-buttons {
                width: 100%;
            }

            .btn-action {
                flex: 1;
                justify-content: center;
            }

            .chat-container {
                padding: 20px;
            }

            .message {
                max-width: 85%;
            }
        }
    </style>
</head>

<body>
<jsp:include page="adminNav.jsp" />

<div class="content">
    <div class="container">
        <%
            // Receive userId from ChatHistory form or query param
            String userId = request.getParameter("userId");

            ChatService chatService = new ChatService(jdbcconnection.getConnection());
            List<ChatMessage> chatList = chatService.getUserChat(userId);
            int messageCount = (chatList != null) ? chatList.size() : 0;
        %>

        <!-- HEADER -->
        <div class="header-section">
            <div class="header-info">
                <h1><i class="fas fa-comments"></i> Chat Conversation</h1>
                <p>
                    Viewing chat for User ID: <span class="user-badge"><%= userId %></span>
                </p>
            </div>

            <div class="action-buttons">
                <a href="chathistory.jsp" class="btn-action btn-back">
                    <i class="fas fa-arrow-left"></i>
                    Back
                </a>
                <button class="btn-action btn-export" id="exportPdfBtn">
                    <i class="fas fa-file-pdf"></i>
                    Export PDF
                </button>
            </div>
        </div>

        <!-- CHAT CONTAINER -->
        <div class="chat-container">
            <% if (messageCount > 0) { %>
            <div class="message-count">
                <i class="fas fa-envelope"></i>
                Total Messages: <strong><%= messageCount %></strong>
            </div>
            <% } %>

            <div class="chat-box" id="chatContent">
                <% if (chatList != null && !chatList.isEmpty()) {
                    for (ChatMessage m : chatList) {
                %>

                <!-- USER MESSAGE -->
                <div class="message-wrapper user">
                    <div class="message user-msg"><%= m.getSender() %></div>
                    <div class="message-meta">
                        <span class="sender-name">User</span>
                        <span>•</span>
                        <span><%= m.getTimestamp() %></span>
                    </div>
                </div>

                <!-- BOT MESSAGE -->
                <div class="message-wrapper bot">
                    <div class="message bot-msg"><%= m.getMessage() %></div>
                    <div class="message-meta">
                        <span class="sender-name">DISHA</span>
                        <span>•</span>
                        <span><%= m.getTimestamp() %></span>
                    </div>
                </div>

                <%
                    }
                } else {
                %>

                <div class="empty-state">
                    <i class="fas fa-comment-slash"></i>
                    <p>No chat messages found for this user.</p>
                </div>

                <% } %>
            </div>
        </div>
    </div>
</div>

<script>
    // Store chat messages data in JavaScript
    const chatMessages = [
        <% if (chatList != null && !chatList.isEmpty()) {
            for (int i = 0; i < chatList.size(); i++) {
                ChatMessage m = chatList.get(i);
                String senderText = m.getSender().replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "");
                String messageText = m.getMessage().replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "");
                String timestamp = m.getTimestamp().toString();
        %>
        {
            sender: "<%= senderText %>",
            message: "<%= messageText %>",
            timestamp: "<%= timestamp %>"
        }<%= (i < chatList.size() - 1) ? "," : "" %>
        <% } } %>
    ];

    const userId = "<%= userId %>";
    const messageCount = <%= messageCount %>;

    document.getElementById('exportPdfBtn').addEventListener('click', async function () {
        const exportBtn = this;
        const originalText = exportBtn.innerHTML;

        exportBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Generating PDF...';
        exportBtn.disabled = true;

        try {
            const pdfContent = createPdfContent();

            const opt = {
                margin: [15, 15, 15, 15],
                filename: 'Chat_Conversation_' + userId + '_' + new Date().toISOString().split('T')[0] + '.pdf',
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
    });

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
        wrapper.style.padding = '50px 60px';
        wrapper.style.background = 'white';
        wrapper.style.color = '#000000';

        // Header
        const header = document.createElement('div');
        header.style.textAlign = 'center';
        header.style.marginBottom = '30px';
        header.style.paddingBottom = '25px';
        header.style.borderBottom = '3px solid #7b8fe8';

        const title = document.createElement('h1');
        title.textContent = 'Chat Conversation Report';
        title.style.color = '#333333';
        title.style.fontWeight = 'bold';
        title.style.margin = '0 0 15px 0';
        title.style.fontSize = '28px';
        title.style.background = 'none';
        title.style.webkitTextFillColor = 'initial';
        header.appendChild(title);

        const generatedText = document.createElement('p');
        generatedText.textContent = 'Generated on: ' + currentDate + ' at ' + currentTime;
        generatedText.style.color = '#888888';
        generatedText.style.margin = '8px 0';
        generatedText.style.fontSize = '13px';
        header.appendChild(generatedText);

        const userIdText = document.createElement('p');
        userIdText.textContent = 'User ID: ' + userId;
        userIdText.style.color = '#888888';
        userIdText.style.margin = '8px 0';
        userIdText.style.fontSize = '13px';
        header.appendChild(userIdText);

        if (messageCount > 0) {
            const totalText = document.createElement('p');
            totalText.textContent = 'Total Messages: ' + messageCount;
            totalText.style.color = '#888888';
            totalText.style.margin = '8px 0';
            totalText.style.fontSize = '13px';
            header.appendChild(totalText);
        }

        wrapper.appendChild(header);

        // Messages Container
        const messagesContainer = document.createElement('div');
        messagesContainer.style.marginTop = '20px';

        if (chatMessages.length > 0) {
            chatMessages.forEach(function(msg) {
                // User Message
                const userMsgDiv = document.createElement('div');
                userMsgDiv.style.marginBottom = '15px';
                userMsgDiv.style.textAlign = 'right';

                const userMsgBox = document.createElement('div');
                userMsgBox.style.display = 'inline-block';
                userMsgBox.style.maxWidth = '70%';
                userMsgBox.style.background = '#e0f2fe';
                userMsgBox.style.color = '#1e3a8a';
                userMsgBox.style.padding = '10px 14px';
                userMsgBox.style.borderRadius = '10px';
                userMsgBox.style.borderBottomRightRadius = '3px';
                userMsgBox.style.textAlign = 'left';
                userMsgBox.style.fontSize = '12px';
                userMsgBox.style.wordWrap = 'break-word';
                userMsgBox.textContent = msg.sender;

                const userMeta = document.createElement('div');
                userMeta.style.fontSize = '10px';
                userMeta.style.color = '#94a3b8';
                userMeta.style.marginTop = '4px';
                userMeta.textContent = 'User • ' + msg.timestamp;

                userMsgDiv.appendChild(userMsgBox);
                userMsgDiv.appendChild(userMeta);
                messagesContainer.appendChild(userMsgDiv);

                // Bot Message
                const botMsgDiv = document.createElement('div');
                botMsgDiv.style.marginBottom = '20px';
                botMsgDiv.style.textAlign = 'left';

                const botMsgBox = document.createElement('div');
                botMsgBox.style.display = 'inline-block';
                botMsgBox.style.maxWidth = '70%';
                botMsgBox.style.background = '#d1fae5';
                botMsgBox.style.color = '#065f46';
                botMsgBox.style.padding = '10px 14px';
                botMsgBox.style.borderRadius = '10px';
                botMsgBox.style.borderBottomLeftRadius = '3px';
                botMsgBox.style.fontSize = '12px';
                botMsgBox.style.wordWrap = 'break-word';
                botMsgBox.textContent = msg.message;

                const botMeta = document.createElement('div');
                botMeta.style.fontSize = '10px';
                botMeta.style.color = '#94a3b8';
                botMeta.style.marginTop = '4px';
                botMeta.textContent = 'DISHA • ' + msg.timestamp;

                botMsgDiv.appendChild(botMsgBox);
                botMsgDiv.appendChild(botMeta);
                messagesContainer.appendChild(botMsgDiv);
            });
        } else {
            const emptyMsg = document.createElement('p');
            emptyMsg.textContent = 'No chat messages found for this user.';
            emptyMsg.style.textAlign = 'center';
            emptyMsg.style.color = '#94a3b8';
            emptyMsg.style.padding = '40px 20px';
            messagesContainer.appendChild(emptyMsg);
        }

        wrapper.appendChild(messagesContainer);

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
        footerLine2.textContent = '© ' + year + ' All Rights Reserved';
        footerLine2.style.margin = '6px 0';
        footer.appendChild(footerLine2);

        const footerLine3 = document.createElement('p');
        footerLine3.textContent = 'Note: This is a complete transcript of the chat conversation.';
        footerLine3.style.margin = '6px 0';
        footerLine3.style.fontStyle = 'italic';
        footer.appendChild(footerLine3);

        wrapper.appendChild(footer);

        return wrapper;
    }
</script>

</body>
</html>