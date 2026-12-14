<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeliveryPersonDashboard.aspx.cs" Inherits="Deligo.DeliveryPersonDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
                :root {
            --primary-color: #2a9d8f;
            --secondary-color: #f4a261;
            --bg-color: #fefae0;
            --card-bg: #ffffff;
            --text-dark: #264653;
            --text-muted: #555;
            --ocean-blue: #2a9d8f;
            --sand-tan: #e9c46a;
            --coral: #f4a261;
            --deep-blue: #264653;
            --seafoam: #8ecae6;
            --light-sand: #fefae0;
            --white: #ffffff;
            --dark: #264653;
        }

        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-dark);
        }

        /* HEADER */
        .header-container {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            background-color: var(--card-bg);
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 100;
        }

        .menu-toggle {
            font-size: 28px;
            color: var(--text-dark);
            cursor: pointer;
            margin-right: 50px;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
            color: var(--ocean-blue);
            display: flex;
            align-items: center;
        }
        
        .logo i {
            margin-right: 10px;
        }


        .profile-container {
            width: 45px;
            height: 45px;
            border-radius: 50%;
            background-color: #e0e0e0;
            display: flex;
            justify-content: center;
            align-items: center;
            cursor: pointer;
            margin-left: auto;
            margin-right: 30px;
            text-decoration: none;
        }

        .profile-container i {
            font-size: 22px;
            color: var(--text-dark);
        }

        /* SIDEBAR */
        .sidebar {
            position: fixed;
            top: 70px;
            left: 0;
            width: 220px;
            height: 100%;
            background-color: var(--secondary-color);
            padding-top: 20px;
            transition: transform 0.3s ease;
            z-index: 90;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 20px;
            text-decoration: none;
            color: var(--text-dark);
            font-weight: 600;
            border-radius: 0 20px 20px 0;
            margin: 5px 0;
            transition: all 0.3s ease;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background-color: var(--primary-color);
            color: #fff;
        }

        .sidebar-closed .sidebar { transform: translateX(-220px); }

        /* Main Content */
        .main-content {
            padding: 120px 20px 20px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            transition: margin-left 0.3s ease;
            margin-left: 220px; /* Sidebar open offset */
        }

        body.sidebar-open .main-content {
            margin-left: 220px;
        }

        /* Dashboard Cards */
        .dashboard-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            width: 100%;
            max-width: 1000px;
        }

        .order-card {
            background-color: var(--card-bg);
            border-radius: 12px;
            padding: 20px;
            width: 280px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            display: flex;
            flex-direction: column;
        }

        .order-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.15);
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
            margin-bottom: 15px;
        }

        .order-header h3 {
            margin: 0;
            color: var(--primary-color);
            font-size: 18px;
        }

        .order-header .order-id {
            font-size: 20px;
            color: var(--text-muted);
        }

        .order-details p {
            margin: 5px 0;
            font-size: 13px;
            display: flex;
            justify-content: space-between;
            border-bottom: 1px dotted #ccc;
            padding-bottom: 3px;
        }

        .order-details p:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }

        .order-details p strong {
            color: var(--text-dark);
        }

        .card {
            background-color: var(--card-bg);
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            padding: 20px;
            transition: transform 0.3s ease-in-out;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
        }

.card:hover {
            transform: translateY(-5px);
        }
        
        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: transparent;
            border-radius: 10px;
            opacity: 0.1;
            z-index: 1;
        }
        
        .card.categories::before, .card.users::before {
            background-color: #4A90E2;
        }
        
        .card.products::before, .card.pending::before {
            background-color: #ff6b81;
        }
        
        .card.orders::before, .card.sold::before {
            background-color: #5CB85C;
        }

        .card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 15px;
            position: relative;
            z-index: 2;
        }

        .card-header .icon-container {
            width: 45px;
            height: 45px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 24px;
        }
        
        .icon-container.blue { background-color: #4A90E2; }
        .icon-container.red { background-color: #ff6b81; }
        .icon-container.green { background-color: #5CB85C; }

        .title-and-value {
            text-align: right;
        }

        .card-title {
            color: var(--text-dark);
            font-size: 1.1em;
            margin: 0;
        }

        .card-value {
            font-size: 2.5em;
            font-weight: bold;
            color: var(--primary-color);
            margin: 0;
        }

        .card-details {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--text-muted);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.2s ease;
            position: relative;
            z-index: 2;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }
        
        .card-details:hover {
            color: var(--primary-color);
        }
        
        /* NEW STYLES */
        .card-body {
            display: flex;
            flex-direction: column;
            gap: 10px;
            margin-bottom: 15px;
        }
        
        .card-body input[type="text"], .card-body input[type="password"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-family: inherit;
        }
        
        .button-group {
            display: flex;
            gap: 10px;
        }
        
        .button-group .btn {
            flex: 1;
            padding: 10px;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            color: white;
        }
        
        .button-group .btn-confirm {
            background-color: #5CB85C; /* Green color for confirm */
            position: relative;
            z-index: 10;

        }
        
        .button-group .btn-confirm:hover {
            background-color: #4CAF50;
        }
        
        .button-group .btn-cancel {
            background-color: #ff6b81; /* Red color for cancel */
            position: relative;
            z-index: 10;

        }
        
        .button-group .btn-cancel:hover {
            background-color: #f44336;
        }

        @media (max-width: 768px) {
            .main-content {
                padding-top: 80px;
            }
        }

        /* MODAL STYLES */
.modal {
    display: none; /* Hidden by default */
    position: fixed; /* Stay in place */
    z-index: 200; /* Sit on top */
    left: 0;
    top: 0;
    width: 100%; /* Full width */
    height: 100%; /* Full height */
    overflow: auto; /* Enable scroll if needed */
    background-color: rgba(0,0,0,0.4); /* Black w/ opacity */
    justify-content: center;
    align-items: center;
    backdrop-filter: blur(5px);
}

.modal-content {
    background-color: var(--card-bg);
    margin: 15% auto; /* 15% from the top and centered */
    padding: 20px;
    border: 1px solid #888;
    width: 80%; /* Could be more or less, depending on screen size */
    max-width: 400px;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
    position: relative;
    text-align: center;
}

.close-btn {
    color: var(--text-muted);
    font-size: 28px;
    font-weight: bold;
    position: absolute;
    top: 10px;
    right: 20px;
    cursor: pointer;
    transition: color 0.3s ease;
}

.close-btn:hover,
.close-btn:focus {
    color: var(--primary-color);
    text-decoration: none;
    cursor: pointer;
}

.modal-body {
    padding: 20px 0;
}

.modal-body h2 {
    color: var(--primary-color);
    margin-bottom: 20px;
}

.modal-body p {
    margin: 10px 0;
    font-size: 1.1em;
    color: var(--text-dark);
}

/* Make modal visible when it's active */
.modal.is-active {
    display: flex;
}

/* NEW STYLES for EDIT Button */
.button-group .btn-edit {
    background-color: var(--primary-color);
}

.button-group .btn-edit:hover {
    background-color: #268a7e; /* A slightly darker shade for the hover effect */
}
 
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header-container">
            <div class="menu-toggle"><i class="fa fa-bars"></i></div>
            <div class="logo">
                <i class="fas fa-fish"></i>
                Myeik-DeliGo
            </div>
            <asp:LinkButton ID="btnresaccount" runat="server" CssClass="profile-container" OnClick="btnresaccount_Click"><i class="fa fa-user"></i></asp:LinkButton>
        </div>

        <div class="sidebar sidebar-active" id="sidebar">
            <a href="DeliveryPersonDashboard.aspx" class="active"><i class="fa fa-cutlery"></i> Request Order</a>
            <a href="Order Confirm.aspx"><i class="fa fa-shopping-cart"></i> Orders Confirm</a>
            <a href="DeliveryHistory.aspx"><i class="fa fa-list-alt"></i> Delivery History</a>
        </div>

        <div class="main-content" id="main-content">
            <div class="dashboard-container">
                <asp:Repeater ID="rptOrders" runat="server" OnItemCommand="rptOrders_ItemCommand">
    <ItemTemplate>
        <div class="order-card">
                <div class="order-header">
                    <h1 class="order-id"><%# Eval("RestaurantName") %></h1>
                </div>
                <hr /> 
                <div class="order-details">
                    <p><strong>Customer Name:</strong> <%# Eval("CustomerName") %></p>
                    <p><strong>Restaurnat Address:</strong> <%# Eval("RestaurantAddress") %></p>
                    <p><strong>Order Address:</strong> <%# Eval("OrderAddress") %></p>
                    <p><strong>Phone:</strong> <%# Eval("Phone") %></p>
                </div>

            <div class="button-group">
                <asp:Button ID="btnConfirm" runat="server" CssClass="btn btn-confirm"
                    CommandName="Confirm" 
                    CommandArgument='<%# Eval("orderid") %>' Text="Confirm"/>

                <asp:Button ID="btnCancel" runat="server" 
                    CssClass="btn btn-cancel"
                    CommandName="Cancel" 
                    CommandArgument='<%# Eval("orderid") %>' Text="Cancel"/>
            </div>
        </div>
    </ItemTemplate>
</asp:Repeater>

            </div>
        </div>
    
    <div id="profile-modal" class="modal">
        <div class="modal-content">
            <span class="close-btn">&times;</span>
            <div class="modal-body">
                <h2>Deliver Profile</h2>
                <p><strong>Name:</strong> John Doe</p>
                <p><strong>Email:</strong> johndoe@example.com</p>
                <p><strong>Password:</strong> ********</p>


                <div class="button-group">
    
    <button class="btn btn-edit">Edit</button>
                    <button class="btn btn-cancel">Cancel</button>
</div>
            </div>
        </div>
    </div>
    </form>
    <script>
        const sidebar = document.getElementById('sidebar');
const body = document.body;
const menuToggle = document.querySelector('.menu-toggle');
const profileIcon = document.getElementById('profile-icon');
const profileModal = document.getElementById('profile-modal');
const closeBtn = document.querySelector('.close-btn');

menuToggle.addEventListener('click', function () {
    body.classList.toggle('sidebar-closed');
});

function toggleProfileModal() {
    profileModal.style.display = profileModal.style.display === 'block' ? 'none' : 'block';
}

menuToggle.addEventListener('click', toggleMenu);
profileIcon.addEventListener('click', toggleProfileModal);
closeBtn.addEventListener('click', toggleProfileModal);

// Close the modal if the user clicks outside of it
window.addEventListener('click', function (event) {
    if (event.target === profileModal) {
        profileModal.style.display = 'none';
    }
});
    </script>
</body>
</html>
