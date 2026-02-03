<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Disha Chatbot</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* --- FIXED NAVBAR --- */
        .soft-navbar {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 999;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            box-shadow: 0 4px 20px rgba(102, 126, 234, 0.4);
        }

        /* Modern gradient background */
        body {
            margin: 0;
            padding-top: 90px;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            height: 100vh;
            display: flex;
            flex-direction: column;
            font-family: 'Inter', sans-serif;
            overflow: hidden;
        }

        /* ---- MODERN GLASS-MORPHISM CHAT HEADER --- */
        .chat-header {
            padding: 1.5rem;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            color: #1e293b;
            font-weight: 600;
            text-align: center;
            font-size: 1.3rem;
            width: 95%;
            max-width: 900px;
            margin: 0 auto 15px auto;
            border-radius: 20px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.18);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .chat-header-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.3rem;
        }

        .chat-container {
            flex: 1;
            display: flex;
            flex-direction: column;
            max-width: 900px;
            width: 95%;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.12);
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.18);
        }

        .chat-body {
            flex: 1;
            padding: 1.5rem;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
            gap: 1rem;
            background: linear-gradient(to bottom, #f8fafc 0%, #f1f5f9 100%);
        }

        .chat-body::-webkit-scrollbar {
            width: 8px;
        }
        .chat-body::-webkit-scrollbar-track {
            background: transparent;
        }
        .chat-body::-webkit-scrollbar-thumb {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 10px;
        }

        .message {
            max-width: 75%;
            padding: 1rem 1.3rem;
            border-radius: 18px;
            font-size: 0.95rem;
            word-wrap: break-word;
            line-height: 1.6;
            animation: slideIn 0.3s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .bot-message {
            background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
            border: 1px solid #e2e8f0;
            color: #334155;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
        }

        .user-message {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            align-self: flex-end;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }

        .chat-footer {
            padding: 1.2rem 1.5rem;
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(10px);
            border-top: 1px solid #e2e8f0;
            display: flex;
            gap: 0.8rem;
            box-shadow: 0 -4px 20px rgba(0, 0, 0, 0.04);
        }

        .chat-footer input {
            flex: 1;
            border-radius: 16px;
            border: 2px solid #e2e8f0;
            padding: 0.9rem 1.2rem;
            font-size: 0.95rem;
            outline: none;
            background: #f8fafc;
            transition: all 0.3s ease;
            font-family: 'Inter', sans-serif;
        }

        .chat-footer input:focus {
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .chat-footer button {
            border: none;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 16px;
            padding: 0 2rem;
            font-weight: 600;
            cursor: pointer;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
            font-family: 'Inter', sans-serif;
        }

        .chat-footer button:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
        }

        .chat-footer button:active {
            transform: translateY(0);
        }

        .chat-footer button:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .bot-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 700;
            font-size: 1rem;
            flex-shrink: 0;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }

        .bot-row {
            display: flex;
            align-items: flex-end;
            gap: 0.8rem;
            align-self: flex-start;
        }

        .typing-dots {
            display: flex;
            gap: 5px;
            align-items: center;
            padding: 1rem 1.3rem;
        }

        .typing-dots span {
            width: 10px;
            height: 10px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            animation: blink 1.4s infinite;
        }
        .typing-dots span:nth-child(2) { animation-delay: .2s; }
        .typing-dots span:nth-child(3) { animation-delay: .4s; }

        @keyframes blink {
            0%, 60%, 100% {
                transform: translateY(0);
                opacity: .4;
            }
            30% {
                transform: translateY(-8px);
                opacity: 1;
            }
        }

        .error-message {
            background: linear-gradient(135deg, #fee2e2 0%, #fecaca 100%) !important;
            color: #991b1b;
            border: 1px solid #fca5a5 !important;
        }

        .timestamp {
            font-size: 0.7rem;
            color: #94a3b8;
            margin-top: 0.3rem;
            display: block;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .chat-header {
                font-size: 1.1rem;
                padding: 1.2rem;
            }

            .message {
                max-width: 85%;
                font-size: 0.9rem;
            }

            .chat-footer input {
                font-size: 0.9rem;
            }
        }
    </style>
</head>

<body>

<!-- FIXED NAVBAR -->
<div class="soft-navbar">
    <%@ include file="navbar.jsp" %>
</div>

<!-- CHAT HEADER -->
<div class="chat-header">
    <div class="chat-header-icon">💬</div>
    <div>Chat with Disha</div>
</div>

<!-- CHAT CONTAINER -->
<div class="chat-container">
    <!-- CHAT BODY -->
    <div class="chat-body" id="chatBody">
        <div class="bot-row">
            <div class="bot-avatar">D</div>
            <div class="message bot-message">
                Hello! I'm Disha, your virtual assistant 🌸<br>
                How can I help you today?
            </div>
        </div>
    </div>

    <!-- CHAT FOOTER -->
    <div class="chat-footer">
        <input type="text" id="userInput" placeholder="Type your message..." autocomplete="off">
        <button id="sendBtn" type="button">Send</button>
    </div>
</div>

<script>
    const sendBtn = document.getElementById("sendBtn");
    const userInput = document.getElementById("userInput");
    const chatBody = document.getElementById("chatBody");

    window.onload = () => userInput.focus();

    sendBtn.addEventListener("click", sendMessage);

    userInput.addEventListener("keypress", e => {
        if (e.key === "Enter") {
            e.preventDefault();
            sendMessage();
        }
    });

    async function sendMessage() {
        const text = userInput.value.trim();
        if (!text) return;

        userInput.disabled = true;
        sendBtn.disabled = true;

        appendUserMessage(text);
        userInput.value = "";

        const loader = showTypingIndicator();

        try {
            const contextPath = "<%= request.getContextPath() %>";
            const res = await fetch(contextPath + "/ollama-chat", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                body: "message=" + encodeURIComponent(text)
            });

            if (loader.parentNode) chatBody.removeChild(loader);

            const data = await res.json();
            appendBotMessage(data.response || data.reply || "No response");

        } catch (err) {
            if (loader.parentNode) chatBody.removeChild(loader);
            appendBotMessage("⚠️ Error: " + err.message, true);
        }

        userInput.disabled = false;
        sendBtn.disabled = false;
        userInput.focus();
    }

    function appendUserMessage(text) {
        const msg = document.createElement("div");
        msg.className = "message user-message";
        msg.innerHTML = text + '<span class="timestamp">' + getCurrentTime() + '</span>';
        chatBody.appendChild(msg);
        scrollToBottom();
    }

    function appendBotMessage(text, error = false) {
        const row = document.createElement("div");
        row.className = "bot-row";

        const avatar = document.createElement("div");
        avatar.className = "bot-avatar";
        avatar.textContent = "D";

        const msg = document.createElement("div");
        msg.className = "message bot-message" + (error ? " error-message" : "");
        msg.innerHTML = text.replace(/\n/g, "<br>") + '<span class="timestamp">' + getCurrentTime() + '</span>';

        row.appendChild(avatar);
        row.appendChild(msg);
        chatBody.appendChild(row);
        scrollToBottom();
    }

    function showTypingIndicator() {
        const row = document.createElement("div");
        row.className = "bot-row";

        const avatar = document.createElement("div");
        avatar.className = "bot-avatar";
        avatar.textContent = "D";

        const dots = document.createElement("div");
        dots.className = "message bot-message typing-dots";
        dots.innerHTML = "<span></span><span></span><span></span>";

        row.appendChild(avatar);
        row.appendChild(dots);
        chatBody.appendChild(row);

        scrollToBottom();
        return row;
    }

    function getCurrentTime() {
        const now = new Date();
        return now.toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit' });
    }

    function scrollToBottom() {
        chatBody.scrollTop = chatBody.scrollHeight;
    }
</script>

</body>
</html>