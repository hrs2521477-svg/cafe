<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="bean.Menu" %>


<html>

<head>

<title>
メニュー一覧
</title>

</head>


<body>


<%@ include file="/header.html" %>



<h1>メニュー一覧</h1>



<%

ArrayList<Menu> menuList =
(ArrayList<Menu>) request.getAttribute("menuList");


if(menuList != null && !menuList.isEmpty()){


for(Menu menu : menuList){


%>



<form action="<%=request.getContextPath()%>/OrderServlet" method="post">


<table border="1">


<tr>

<td>
商品名
</td>

<td>
<%= menu.getName() %>
</td>

</tr>



<tr>

<td>
カテゴリー
</td>

<td>
<%= menu.getCategory() %>
</td>

</tr>



<tr>

<td>
価格
</td>

<td>
<%= menu.getPrice() %> 円
</td>

</tr>



<tr>

<td>
数量
</td>

<td>

<input 
type="number"
name="quantity"
value="1"
min="1">

</td>


</tr>


</table>



<input 
type="hidden"
name="menuId"
value="<%= menu.getId() %>"
>


<br>


<button type="submit">

注文する

</button>



</form>


<hr>



<%


}


}else{


%>


<p>
メニューがありません
</p>


<%


}


%>




<%@ include file="/footer.html" %>



</body>


</html>