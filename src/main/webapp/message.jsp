
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Messages</title>
    <%@ include file="head.jsp" %>
    <%@ include file="header.jsp" %>
     <link href="css/style.css" rel="stylesheet">
</head>
<body>

<div class="container py-5">
    <h2>Messages</h2>
    <div class="message-container">
        <!-- Chat List -->
        <div class="chat-list">
            <%-- Example chat items --%>
            <div class="chat-item unread" onclick="openChat('Alex Smith')">
                <span class="name">Alex Smith</span>
                <span class="time">10:45 AM</span>
            </div>
            <div class="chat-item" onclick="openChat('Emily Johnson')">
                <span class="name">Emily Johnson</span>
                <span class="time">Yesterday</span>
            </div>
            <div class="chat-item unread" onclick="openChat('Michael Brown')">
                <span class="name">Michael Brown</span>
                <span class="time">2:30 PM</span>
            </div>
        </div>

        <!-- Chat Area -->
        <div class="chat-area">
            <div class="chat-header" id="chatHeader">Select a chat</div>

            <div class="chat-messages" id="chatMessages">
                <!-- Messages will be loaded dynamically -->
            </div>

            <div class="chat-input">
                <textarea id="messageInput" rows="1" placeholder="Type a message..."></textarea>
                <button onclick="sendMessage()">Send</button>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>

<script>
        let currentUserId = '<%= session.getAttribute("currentUserId") %>';
        let selectedReceiverId = null;

        function openChat(receiverId) {
            selectedReceiverId = receiverId; // Set the receiver ID for later use
            fetch(`fetchMessages.jsp?sender_id=${currentUserId}&receiver_id=${receiverId}`)
                .then(response => response.text())
                .then(html => {
                    document.getElementById('chatMessages').innerHTML = html;
                    document.getElementById('chatHeader').textContent = `Chat with ${receiverId}`;
                });
        }

        function sendMessage(receiverId) {
            const messageText = document.getElementById('messageInput').value.trim();
            if (messageText) {
                fetch('sendMessage.jsp', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: `sender_id=${currentUserId}&receiver_id=${receiverId}&message_text=${encodeURIComponent(messageText)}`
                })
                    .then(response => response.text())
                    .then(html => {
                        document.getElementById('chatMessages').innerHTML += html;
                        document.getElementById('messageInput').value = '';
                        document.getElementById('chatMessages').scrollTop = document.getElementById('chatMessages').scrollHeight;
                    });
            }
        }
</script>

</body>
</html>
