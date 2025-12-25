<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
  <style>
    h1{
    color: red;
    margin-left: 300px;
    margin-top: 30px;
}
h2{
    color: #8CE4FF;
    margin-left: 530px;

}
body{
    background-color: black;
}
span,legend{
    color: white;
}
table,th,td{
    border: 1px solid yellow;
    color: white;
}
b{
    color:red;
}
.Tables{
    margin-top: 40px;
    margin-left: 300px;
}
.buttons{
    margin-left: 450px;
    margin-top: 15px;
}
.input_data{
    color: #38E54D;
    font-size: 16px;
    padding: 6px;
    font-weight: bolder;
    
}

.clear_data{
    color: red;
    font-size: 16px;
    padding: 6px;
    font-weight: bolder;
}

.input,.input_data,.clear_data{
    background-color:#5B532C;
}
.input{
    margin-left: 25px;
    margin-right: 25px;
    margin-top: 5px;
    margin-bottom: 5px;
    width: 120px;
    height: 25px;
    color:white;
}
.details{
    margin-left: 370px;
    margin-top: 30px;
    margin-bottom: 30px;
}
fieldset{
    margin-top: 20px;
}
.Results{
    color: white;
    margin-left: 600px;
    margin-top: 30px;
}
#Parts_table{
  
    margin-top: 40px;
    margin-left: 200px;
}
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
        border : 2px solid white;
  </style>
</head>
<body>
    <h1>Welcome to the Fall 2025 Project 4 Enterprise System</h1>
    <h2> Data Entry Application</h2><hr>

<div class="details">
    <span>You are connected to the Project 4 Enterprise System database as a <b>data-entry-level</b>user.<br>
        Entry the data values in a form below to add a new record to the corresponding database table.</span>
    </div>
    <hr>

    <fieldset>
        <legend>Supplier record Insert</legend>
       <form action="suppliersInsert" method="post">
        <div class="Tables">
        <table>
            <tr>
                <th>snum</th>
                <th>sname</th>       
                <th>status</th>
                <th>city</th>
            </tr>
            <tr>
                <td><input type="text" name="snum" 	 class="input"></td>
                <td><input type="text" name="sname"  class="input"></td>
                <td><input type="text" name="status" class="input"></td>
                <td><input type="text" name="city"	 class="input"></td>
            </tr>
        </table>
        </div>
<div class="buttons">
  <button type="submit" name="action" value="Execute" class="input_data">Enter Supplier Record Into Database</button>
    <button type="submit" name="action" value="clear"	class="clear_data">Clear Data and Results</button>
</div>
       </form>

    </fieldset>
    <fieldset>
        <legend>Parts record Insert</legend>
        <form action="partsInsert" method="post">
                <div  id="Parts_table">
        <table>
            <tr>
                <th>pnum</th>
                <th>pname</th>       
                <th>color</th>
                <th>weight</th>
                <th>city</th>
            </tr>
            <tr>
                <td><input type="text" name="pnum"	 class="input"></td>
                <td><input type="text" name="pname"  class="input"></td>
                <td><input type="text" name="color"  class="input"></td>
                <td><input type="text" name="weight" class="input"></td>
                <td><input type="text" name="city" 	 class="input"></td>
            </tr>
        </table>
        </div>
<div class="buttons">
    
  <button type="submit" name="action" value="Execute" class="input_data">Enter Part Record Into Database</button>
    <button type="submit" name="action" value="clear"	class="clear_data">Clear Data and Results</button>
</div>
        </form>

    </fieldset>
   
    <fieldset>
        <legend>Jobs Record Insert</legend>

<form action="jobsInsert" method="post">
                <div class="Tables">

                    <table>
                        <tr>
                            <th>jnum</th>
                            <th>jname</th>       
                            <th>numworkers</th>
                            <th>city</th>
                        </tr>
                        <tr>
                            <td><input type="text" name="jnum" 		 class="input"></td>
                            <td><input type="text" name="jname" 	 class="input"></td>
                            <td><input type="text" name="numworkers" class="input"></td>
                            <td><input type="text" name="city" 		 class="input"></td>
                        </tr>
                    </table>
                </div>
 <div class="buttons">

    <button type="submit" name="action" value="Execute" class="input_data">Enter Jobs Record Into Database</button>
    <button type="submit" name="action" value="clear"	class="clear_data">Clear Data and Results</button>
</div>
</form>

    </fieldset>
    <fieldset>
        <legend>Shipments Record Insert</legend>
        <form action="shipmentsInsert" method="post">
        <div class="Tables">

            <table>
                <tr>
                    <th>snum</th>
                    <th>pnum</th>       
                    <th>jnum</th>
                    <th>quantity</th>
            </tr>
            <tr>
                <td><input type="text" name="snum"	  class="input"></td>
                <td><input type="text" name="pnum"	  class="input"></td>
                <td><input type="text" name="jnum"	  class="input"></td>
                <td><input type="text" name="quantity"class="input"></td>
            </tr>
        </table>
    </div>
<div class="buttons">

    <button type="submit" name="action" value="Execute" class="input_data">Enter Supplier Record Into Database</button>
    <button type="submit" name="action" value="clear" class="clear_data">Clear Data and Results</button>
</div>
        </form>
    </fieldset><hr>

    <div class="Results">Execution Results:</div>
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