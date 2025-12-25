<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Main</title>
<style>
body{
    background-color: black;
	margin:0px;
	padding: 0px;
}
.Container{
	background-color : Black;
	height : 100vh;
}
#Heading{
	color:yellow;
	Padding-top: 70px;
	Padding-left : 300px;
}
.Description{
	color:#08CB00;
	font-size:30px;
	padding-left:170px;
}
.Authenicate-Text{
	color:Red;
	font-size:30px;
	padding-left:500px;
	padding-bottom:10px;
}
.Form{
	padding-top:80px;
	padding-left:500px;
	padding-bottom:70px;
}
.Label-txt{
	color:yellow;
	font-size:20px;
}
#fname{
	margin-left:30px;
}
#password{
	margin-left:38px;
}
.Ath-btn{
	margin-top:40px;
	margin-left:80px;
	background-color:Black;
	color:#08CB00;
	font-size:20px;
} 

#authentication-container{
	background-color : blue;
    width:fit-content;
    margin-left: 350px;
    margin-top: 70px;
    margin-bottom: 150px;
}
#Authentication-heading{
	color:Yellow;
    font-size: 40px;
}
.error-text{
    color: red;
    margin-left: 430px;
    font-size: 40px;
    font-weight: bolder;
}
.Authentication-details{
  margin-left: 520px;
  margin-top: 50px;
}
.paragraph{
    color: #08CB00;
    margin-top: 30px;
    font-size: 20px;
}
#para2{
    margin-left: 60px;
}
#para3{
    margin-left: 80px;
}
.tryAgainBtn{   background: none;
    border: none;
    color: #08CB00;
    cursor: pointer;
    font-size: 20px;
}
.tryAgainBtn:hover {
    color: red;
    text-decoration: underline;
}
</style>
</head>
<body>
<div id="authentication-container">
<h2 id="Authentication-heading">CNT 4714 FALL 2025 - Enterprise System</h2>
</div>
<span class="error-text">AUTHENTICATION ERROR</span>
<form action="authenticationServlet" method="get">
<div class="Authentication-details">
<p class="paragraph">Username and Password Not Recognized</p>
<p class="paragraph" id="para2">Access to System is Denied</p>
<p class="paragraph" id="para3" >Please <Button type="submit" name="tryAgain" class="tryAgainBtn" value="Again">Try Again</Button> Later</p> 
</div>
</form>

</body>
</html>