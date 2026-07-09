<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home Page</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>


    <hr>
    <div class="main">
        <nav>
            <img src="images/logo.png" width="50px" style="padding-left: 30px;">

            <ul class="navBar">
                <li> <a href="index.html">Donation Bank</a></li>
                <li> <a href="login.jsp"> Admin </a></li>
                <li> <a href="request.html"> Charity </a></li>


            </ul>
        </nav>
        <div class="banner">
            <h1>Login</h1>
            <%
           Cookie cookies[] = request.getCookies(); 
           if(cookies!=null){

        	   for(int i = 0; i < cookies.length; i++){
        		   
        	   
                String status=cookies[i].getValue();  

			    if(status.equals("error")){%>
			   
<p style="
  text-align: center;
  background-color: #FFE0E0;
  width: 400px;
  margin: auto;
  padding: 10px 0px"> Invalid ID or Password </p> <br>

    		<%
    		Cookie ck=new Cookie("status","");  
					        ck.setMaxAge(0);  
					        response.addCookie(ck); 
    		
			    }}  }
            %>
           
  <form action="<%=request.getContextPath()%>/Login" method="post">            
                <label for="id"> Employee ID <br>
                <input type="text" placeholder="Enter Your Employee ID" name="id" />
            </label> <br>
            <label for="password"> Password <br>
                <input type="password" placeholder="Enter Your Password" name="password">
            </label> <br>
                <input type="submit" value="Login" class="button">
                <br> <br>
            </form>
        </div>
        <hr>
         
        <hr>
        <footer>
            <a href="" class="link">
                <img src="images/x.png" alt="" width="50px">
            </a>
            <a href="" class="link">
                <img src="images/instagram.png" alt="" width="50px">
            </a>
        </footer>
    

    </div>
</body>
</html>