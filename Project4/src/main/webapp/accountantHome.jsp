<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Project 4 Enterprise System</title>
<style>
    body {
        background-color: black;
        color: white;
        font-family: Arial;
        text-align: center;
    }
  td{
        padding:10px;
        padding-left:20px;}
    h1 {
        color: #8CE4FF;
        font-size: 36px;
        margin-top: 20px;
    }

    h2 {
        color: #00FF00;
        margin-top: 10px;
        font-size: 22px;
        margin-bottom: 40px;
    }

    .section-box {
        margin-top: 20px;
        border-top: 2px solid gray;
        padding-top: 20px;
        width: 90%;
        margin-left: auto;
        margin-right: auto;
        margin-bottom: 50px;
    }

    .middle-text {
        margin-bottom: 20px;
        color: #CCCCCC;
    }

    .options-box {
        background-color: #333333;
        width: 90%;
        margin: auto;
        padding: 20px;
        text-align: left;
        border-radius: 5px;
    }

    .options-box a {
        color: #66a3ff;
        font-size: 18px;
        text-decoration: none;
    }

    .btn {
        padding: 10px 20px;
        font-size: 18px;
        margin: 10px;
        border: none;
        cursor: pointer;
        width: 200px;
    }

    .green-btn {
        background-color: #2ECC71;
        color: black;
    }

    .red-btn {
        background-color: #E74C3C;
        color: black;
    }

    .exec-title {
        margin-top: 20px;
        font-size: 20px;
        text-decoration: underline;
    }
    .details{
        margin-top: 20px;
        margin-bottom: 30px;
    }
    .Buttons{
        margin-left: 400px;
        margin-top: 50px;
    }
       .circle-checkbox {
        width: 18px;
        height: 18px;
        border: 2px solid black;
        border-radius: 50%;
        cursor: pointer;
        margin-top:20px;
    }
    b{
        color: yellow;
        margin-left: 10px;
        
    }
      .Table{
        margin-left:950px;
        margin-top:20px;
        }   
        table,th,td{
        border:1px solid yellow;}
        
        
        .alert{
        background-color:red;
        color:white;
        margin-left:350px;
        width:750px;
        height:40px;
        padding-top:5px;
        border : 2px solid white;
        }
        .alert-success{
        background-color:green;
        color:black;
        font-size:bolder;
        margin-left:450px;
        width:450px;
        height:30px;
        padding-top:5px;
        border : 2px solid white;}
        
</style>
</head>

<body>

    <h1>Welcome to the Fall 2025 Project 4 Enterprise System</h1>
    <h2>A Servlet/JSP-based Multi-tiered Enterprise Application Using A Tomcat Container</h2>

    <div class="section-box">
        <div class="middle-text">
            You are connected to the Project 4 Enterprise System database as an 
            <span style="color: #00FF00;">accountant-level user</span>.<br>
            Please select the operation you would like to perform from the list below.
        </div>
    </div>
<form action="accountantUser" method="get">
    <div class="options-box">
        <ul>
            <input type="radio" name="choice" class="circle-checkbox" value="MaxValueSupplier"><b class="radio_">Get The Maximum Status Value Of All Suppliers</b> (Returns a maximum value)
            <br><br>
            <input type="radio" name="choice" class="circle-checkbox" value="TotalWeight"><b>Get The Total Weight Of All Parts</b> (Returns a sum)
           <br><br>
            <input type="radio" name="choice" class="circle-checkbox" value="TotalShipments"><b>Get The Total Number of Shipments</b> (Returns the current number of shipments in total)
            <br><br>
            <input type="radio" name="choice" class="circle-checkbox" value="JobandWorkers"><b>Get The Name And Number Of Workers Of The Job With The Most Workers</b> (Returns two values)
          <br><br>
            <input type="radio" name="choice" class="circle-checkbox" value="NameandStatus"><b>List The Name And Status Of Every Supplier </b> (Returns a list of supplier names with status)
        </ul>
        <div class="Buttons">

            <button type="submit" name="action" value="Execute"class="btn green-btn">Execute Command</button>
            <button type="submit" name="action" value="Clear"class="btn red-btn">Clear Results</button>
        </div>
    </div>
</form>

    <div class="details">All Execution results will appear below this line.</div><hr>



    <div class="exec-title">Execution Results:</div>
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
</body>
</html>
