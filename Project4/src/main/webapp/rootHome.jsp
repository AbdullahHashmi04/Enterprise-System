<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
@charset "UTF-8";
     body {
            background: #000;
            color: white;
            font-family: Arial, sans-serif;
            text-align: center;
        }
        h1{
        color:orange;}
        h2{
        color:green;
        }
        .input-area { 
            width: 70%;
            height: 200px;
            border: 2px solid white;
            margin: 20px auto;
            color: black;
            box-sizing: border-box;
        }

        textarea {
           
            color: black;
            width: 100%;
            height: 100%;
            border: none;
            resize: none;
            font-size: 18px;
            
        }
        .buttons {
            margin-top: 15px;
        }

        button {
            padding: 10px 25px;
            font-size: 18px;
            margin: 10px;
            border: none;
            cursor: pointer;
            font-weight: bold;
            color: white;
            border-radius: 5px;
        }

        .execute {
            background: green;
        }

        .reset {
            background: red;
        }

        .clear {
            background: orange;
            color: black;
        }

        .result-box {
            width: 80%;
            min-height: 250px;
            background: #111;
            border: 1px solid white;
            margin: 30px auto;
            text-align: left;
            padding: 15px;
        }
        .Table{
        margin-left:700px;
        }
        b{
        color : green;}
        
        table,th,td{
        border:1px solid yellow;
        }
        td{
        padding:10px;
        padding-left:20px;}
        
        .alert{
        background-color:red;
        color:white;
        margin-left:350px;
        width:750px;
        height:20px;
        padding-top:5px;
        border : 2px solid white;
        }
        .alert-success{
        background-color:green;
        color:black;
        font-size:bolder;
        margin-left:450px;
        width:450px;
        height:20px;
        padding-top:5px;
        border : 2px solid white;}
        </style>
</head>
<body>

    <h1>Welcome to the Fall 2025 Project 4 Enterprise System</h1>
    <h2>A Servlet/JSP-based Multi-tiered Enterprise Application Using A Tomcat Container</h2>

    <hr>
    <div class="container">
        <p>You are connected to the Project 4 Enterprise System database as a <b>root-level</b> user.</p>
        <p>Please enter any SQL query or update command in the box below.</p>

    <form action="rootUser" method="get">
        <div class="input-area">
            <textarea placeholder="select * from suppliers" name="inputField"></textarea>
        </div>

        <div class="buttons">
            <button class="execute" type ="submit" name = "action" value = "Execute">Execute Command</button>
            <button class="reset"   type ="reset" name = "action" value="Reset">Reset Form</button>
            <button class="clear"   type ="submit" name = "action" value="Clear">Clear Results</button>
        </div>

    </form>
        <p>All execution results will appear below this line.</p>

        <hr>
  
            <p><b>Execution Results:</b></p>
            <div class="Table">
			<table>
					<tbody>
					
   	 					<c:forEach items="${listOflists}" var="columns">
							<tr>
        						<c:forEach items="${columns}" var="column">
									<td><c:out value="${column}" /></td>
								</c:forEach>
							</tr>
							<tr></tr>
						</c:forEach>
						
					</tbody>
				</table>
            </div>
            <div class="msgbox">

            <c:if test="${errorMsg != null}">
				<div class="alert">
	  				<strong>"${errorMsg}"</strong>.
				</div>
				</c:if>
				
				<c:if test="${successMsg != null}">
				<div class="alert-success">
	  				<strong>"${successMsg}"</strong>.
				</div>
				</c:if>

            </div>
      
    </div>

</body>
</html>