
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Employee Management System</title>
    <style>
    /* Basic Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Poppins", sans-serif;
}

/* Body Background */
body {
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    color: #fff;
}

/* Welcome Header */
.welcome-bar {
    text-align: center;
background: #000;   /* pure black */
padding: 15px;
font-size: 24px;
font-weight: bold;
letter-spacing: 1px;
color: #ffffff;     /* white text */
    
}

/* Navigation bar */
nav {
    background: rgba(0, 0, 0, 0.6);
    padding: 12px;
    text-align: center;
}

nav a {
    text-decoration: none;
    color: #ffeb3b;
    font-size: 20px;
    font-weight: 600;
    margin: 0 18px;
    transition: 0.3s ease-in-out;
}

nav a:hover {
    color: #ffffff;
    border-bottom: 2px solid #ffeb3b;
    padding-bottom: 4px;
}

/* Form Container */
.container {
    width: 35%;
    margin: 30px auto;
    background: rgba(10, 20, 60, 0.85);
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0 0 25px rgba(0, 100, 255, 0.5);
    border: 2px solid #1e90ff;
    color: #e9f1ff;
}

/* Input Fields */
label {
    font-size: 16px;
    font-weight: 600;
    display: block;
    margin-top: 15px;
}

input, textarea {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    border-radius: 6px;
    border: none;
    outline: none;
    font-size: 15px;
}

input:focus,
textarea:focus {
    box-shadow: 0 0 8px #ffeb3b;
}

/* Gender Section */
  .gender {
            display: flex;
            justify-content: space-around;
            margin-top: 5px;
        }

        .gender label {
            font-weight: normal;
        }



/* Submit Button */
button {
    width: 100%;
    margin-top: 20px;
    padding: 12px;
    font-size: 18px;
    font-weight: bold;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    background: #ffca28;
    color: black;
    transition: 0.3s;
}

button:hover {
    background: #ffc107;
    transform: scale(1.03);
}

/* Section Titles */
h1, h2 {
    text-align: center;
    margin-bottom: 15px;
    font-size: 26px;
}
    
     
    </style>
</head>

<body>
    <div class="welcome-bar" >
       <h3>WELCOME TO EMPLOYEE MANAGEMENT SYSTEM</h3>
    </div>

    <nav>
        <a href="index.jsp">Home</a>
        <a href="register.jsp">Registration</a>
        <a href="login.jsp">Login</a>
        <a href="aboutus.jsp">About Us</a>
        <a href="contactus.jsp">Contact Us</a>
    </nav>

    <div id="home" class="container">
		<form action = "saveuser">
		<% if(request.getAttribute("status") != null) { %>
            <h1 style="text-align: center;"><%= request.getAttribute("status")%></h1>
            <% } %>
              <label for="id">ID</label>
            <input type="number" name="id" required />
            
            <label for="name">Name</label>
            <input type="text" name="name" required />

            <label for="email">Email</label>
            <input type="text" name="email" required />

            <label for="password">Password</label>
            <input type="password" name="password" required />

            <label for="age">Enter Age</label>
            <input type="text" name="age" required />


			<label>Gender</label>
            <div class="gender">
                <label><input type="radio" name="gender" value="male" required /> Male</label>
                <label><input type="radio" name="gender" value="female" required /> Female</label>
                <label><input type="radio" name="gender" value="others" required /> Others</label>
            </div>

            <label for="mobile">Mobile</label>
            <input type="text" name="mobile" pattern="[0-9]{10}" required />


            <label for="department">Department</label>
            <input type="text" name="department" required />

            <label for="address">Address</label>
            <textarea name="address" rows="3" required></textarea>

            <button type="submit">Register</button>
        </form>
    </div>
    <div id="registration" class="container">
        
    </div>
    <div id="login" class="container">
        
    </div>

    <div id="admin" class="section-content">
        
    </div>

    <div id="about" class="section-content">
        
    </div>

    <div id="contact" class="section-content">
        
    </div>

    <script>
        function showSection(sectionId) {
            const sections = ['home', 'registration', 'login', 'admin', 'about', 'contact'];
            const backgrounds = {
            	    home: 'url("https://www.bing.com/th/id/OIP.tPKH4kpM7B0uAPpSxaNK4wHaEo?w=245&h=211&c=8&rs=1&qlt=90&o=6&cb=ucfimg1&dpr=1.3&pid=3.1&rm=2&ucfimg=1")',
,

            	    registration: 'url("https://images.pexels.com/photos/1181406/pexels-photo-1181406.jpeg")',

            	    login: 'url("https://wallpaperaccess.com/full/1116894.jpg")',

            	    admin: 'url("https://images.pexels.com/photos/3184360/pexels-photo-3184360.jpeg")',

            	    about: 'url("https://images.unsplash.com/photo-1598257006455-0270f1f2b459")',

            	    contact: 'url("https://images.pexels.com/photos/5668859/pexels-photo-5668859.jpeg")'
            	};






            sections.forEach(id => {
                document.getElementById(id).style.display = (id === sectionId) ? 'block' : 'none';
            });

            document.body.style.backgroundImage = backgrounds[sectionId] || '';
        }

        showSection('home');
    </script>

</body>

</html>