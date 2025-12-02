<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Messages</title>
    <%@include file="head.jsp" %>
    <style>
      body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
            padding-top: 20px;
        }

        h2 {
            font-size: 2rem;
            margin-bottom: 20px;
        }

        /* Chat List Styles */
        .chat-list {
            width: 250px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
            height: 400px;
            overflow-y: auto;
            transition: transform 0.3s ease-in-out;
        }

        .chat-item {
            display: flex;
            justify-content: space-between;
            padding: 15px;
            border-bottom: 1px solid #e5e5e5;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .chat-item:hover {
            background-color: #f1f1f1;
        }

        .chat-item.unread {
            font-weight: bold;
        }

        .chat-item .name {
            font-size: 1rem;
            color: #333;
        }

        .chat-item .time {
            font-size: 0.9rem;
            color: #aaa;
        }

        /* Chat Area Styles */
        .chat-area {
            flex-grow: 1;
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            margin-left: 20px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        .chat-header {
            font-size: 1.5rem;
            margin-bottom: 20px;
            font-weight: bold;
        }

        .chat-messages {
            height: 300px;
            overflow-y: auto;
            margin-bottom: 20px;
        }

        .message {
            margin-bottom: 15px;
            padding: 10px;
            border-radius: 10px;
            max-width: 75%;
        }

        .message.user {
            background-color: #007bff;
            color: #fff;
            margin-left: auto;
        }

        .message.other {
            background-color: #f1f1f1;
            color: #333;
        }

        /* Input Area Styles */
        .chat-input {
            display: flex;
            align-items: center;
        }

        .chat-input textarea {
            width: 100%;
            padding: 10px;
            border-radius: 20px;
            border: 1px solid #ccc;
            resize: none;
            font-size: 1rem;
        }

        .chat-input button {
            padding: 10px 15px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            margin-left: 10px;
            font-size: 1rem;
            transition: background-color 0.3s ease;
        }

        .chat-input button:hover {
            background-color: #0056b3;
        }

        /* Container for both chat list and chat area */
        .message-container {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
        }
    
    </style>
</head>
<body>
<%@include file="header.jsp" %>
<div class="container">
    <h2>Messages</h2>
    <div class="message-container">
        <!-- Chat List -->
        <div class="chat-list">
            <div class="chat-item unread" onclick="openChat('Sampann Tiwari')">
                <span class="name">Sampann Tiwari</span>
                <span class="time">10:45 AM</span>
            </div>
            <div class="chat-item" onclick="openChat('Shubham More')">
                <span class="name">Shubham More</span>
                <span class="time">Yesterday</span>
            </div>
            <div class="chat-item unread" onclick="openChat('Vivek Shelke')">
                <span class="name">Vivek Shelke</span>
                <span class="time">2:30 PM</span>
            </div>
            <div class="chat-item" onclick="openChat('Devyani Patil')">
                <span class="name">Devyani Patil</span>
                <span class="time">5:00 PM</span>
            </div>
            <div class="chat-item" onclick="openChat('Pratik Ronge')">
                <span class="name">Pratik Ronge</span>
                <span class="time">10:30 AM</span>
            </div>
            <div class="chat-item unread" onclick="openChat('Shrirup Inamdar')">
                <span class="name">Shrirup Inamdar</span>
                <span class="time">9:30 AM</span>
            </div>
            <div class="chat-item" onclick="openChat('Geetanjali')">
                <span class="name">Geetanjali</span>
                <span class="time">7:00 AM</span>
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

<script>
    function openChat(userName) {
        let chatHeader = document.getElementById('chatHeader');
        let chatMessages = document.getElementById('chatMessages');
        let messages = '';
        
        if (userName === 'Sampann Tiwari') {
            messages = `
                <div class="message user">Hi, I am looking for a 1BHK flat in Pune. Is your room still available?</div>
                <div class="message other">Yes, it is! The rent is 5,000/month. Would you like to schedule a visit?</div>
                <div class="message user">I m free on weekends. Can I come on Saturday?</div>
                <div class="message other">Saturday works for me! I will send you the address. See you then!</div>
            `;
        } else if (userName === 'Shubham More') {
            messages = `
                <div class="message user">Hello, I m interested in your room in Pune. What is the rent?</div>
                <div class="message other">The rent is 15,000/month. Utilities are 2,000 extra. Let me know if you okay with that.</div>
                <div class="message user">That seems reasonable. What about the deposit amount?</div>
                <div class="message other">The deposit is 15,000 as well. Let me know if you are comfortable with that.</div>
                <div class="message user">I can manage that. Can I see the place tomorrow?</div>
                <div class="message other">Sure, I’ll be free tomorrow at 4 PM. Let me know if that works for you!</div>
            `;
        } else if (userName === 'Vivek Shelke') {
            messages = `
                <div class="message user">Hi, mm looking for a shared apartment in pune. Do you have any options?</div>
                <div class="message other">Yes, I have a 2BHK flat available for 12,000/month. It is a shared apartment. Would you be interested?</div>
                <div class="message user">Sounds good. Is the room fully furnished?</div>
                <div class="message other">Yes, it comes with a bed, study table, and wardrobe. You can move in anytime.</div>
                <div class="message user">Perfect! Can I come by this weekend to check it out?</div>
                <div class="message other">Absolutely, I will send you the address details for Saturday!</div>
            `;
        } else if (userName === 'Devyani Patil') {
            messages = `
                <div class="message user">Hi, is the room in Pune still available? I m looking to move in next month.</div>
                <div class="message other">Yes, it is available! The rent is 20,000/month, and one months rent as a deposit.</div>
                <div class="message user">That works for me. Can I come see the place on Sunday?</div>
                <div class="message other">Sure! Sunday afternoon should be perfect. will share the address soon.</div>
            `;
        } else if (userName === 'Pratik Ronge') {
            messages = `
                <div class="message user">Hello, I saw your listing for a room in Pune. Can you share the details?</div>
                <div class="message other">Yes, I have a 1BHK available. Rent is 22,000/month. Let me know if you r interested!</div>
                <div class="message user">What about utilities? Are there extra charges for them?</div>
                <div class="message other">Utilities are 2,500 extra. Let me know if you need any more information!</div>
                <div class="message user">I am interested. Can I come by this week to have a look?</div>
                <div class="message other">Yes, lets meet on Thursday at 6 PM. See you then!</div>
            `;
        } else if (userName === 'Shrirup Inamdar') {
            messages = `
                <div class="message user">Hi, I am looking for a PG accommodation in Pune. Do you have any available?</div>
                <div class="message other">Yes, I do! Its a shared PG, rent is 12,000/month. Let me know if you would like to know more.</div>
                <div class="message user">What does the rent include? Are meals provided?</div>
                <div class="message other">Rent includes WiFi and water charges. Meals are 4,000 extra. Does that work for you?</div>
                <div class="message user">Sounds good. Can I come by tomorrow?</div>
                <div class="message other">Yes, tomorrow is fine. I will send you the details!</div>
            `;
        } else if (userName === 'Geetanjali') {
            messages = `
                <div class="message user">Hello! am looking for a flat in Pune. Is your apartment still available?</div>
                <div class="message other">Yes, its still available. The rent is 28,000/month. Would you like to schedule a visit?</div>
                <div class="message user">Thats a bit above my budget. Is there room for negotiation?</div>
                <div class="message other">Dont worry! We will be sharing it. let me knwo if that works for you.</div>
            `;
        }

        chatHeader.innerText = userName;
        chatMessages.innerHTML = messages;
    }

    function sendMessage() {
        const messageInput = document.getElementById('messageInput');
        const userMessage = messageInput.value;
        const chatMessages = document.getElementById('chatMessages');

        if (userMessage.trim() !== "") {
            const messageElement = document.createElement('div');
            messageElement.classList.add('message', 'user');
            messageElement.innerText = userMessage;
            chatMessages.appendChild(messageElement);
        }
        messageInput.value = ''; // Clear input
    }
</script>
<%@include file="footer.jsp" %>

</body>
</html>
