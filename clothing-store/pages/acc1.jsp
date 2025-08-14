<%@page contentType="text/html" %>
<%@page pageEncoding="utf-8" %>
<%@ page import="java.sql.*" %>
<%
Connection conn;
PreparedStatement pst;
ResultSet rs;
String url = "jdbc:mysql://localhost:3306/test";
String username = "root";
String password = "1234";
Class.forName("com.mysql.jdbc.Driver");
conn = DriverManager.getConnection(url, username, password);

String id = request.getParameter("id");

pst = conn.prepareStatement("select * from products where id = ?");
pst.setString(1, id);
rs = pst.executeQuery();
%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Clothes to u</title>
    <link rel="stylesheet" href="../assets/css/acc1.css">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Serif+TC:wght@600&display=swap" rel="stylesheet">
    <link rel="icon" href="../assets/image/icon.PNG" type="icon">

</head>

<body>
    <%@include file="./header.jsp" %>


    <hr>

    <!--導覽列結束-->
    <%
    while(rs.next()){
    String price = rs.getString("price");
    String product_name = rs.getString("product_name");
    String pid = rs.getString("id");
    %>
    <div class="page">
        <div class="page1">
            <div class="img">
                <img src="../assets/image/c1/<%= rs.getString("id") %>.jpg" class="photo" id="mainPhoto">
            </div>
            <div class="imgs">
                <img src="../assets/image/acc1-1.jpg" class="photos">
                <img src="../assets/image/acc1-2.jpg" class="photos">
                <img src="../assets/image/acc1-3.jpg" class="photos">
                <img src="../assets/image/acc1-4.jpg" class="photos">
                <img src="../assets/image/acc1-5.jpg" class="photos">
            </div>
        </div>
        <form class="page2" method="post" action="addcar.jsp">
            <div class="name">
                <div class="text1"><%= product_name %></div>
                <div class="price">$<%= price %></div>
                <p>庫存: <%= rs.getString("qty") %> </p>
            </div>
            <br>
            <div class="color">
                <select name="options" id="">
                    <option value="1">白色</option>
                    <option value="2">墨綠色</option>
                    <option value="3">黑色</option>
                    <option value="4">深藍色</option>
                </select>
            </div>

            <br>
            <!--數量鍵開始-->
            <div class="num">
                <input type="button" value="-" class="item_button" onclick="minus()">
                <input type="text" value="1" class="item_num" name="num" id="carnum">
                <input type="button" value="+" class="item_button" onclick="add()">
            </div>
            <!--數量鍵結束-->
            <input type="hidden" name="id" value='<%= pid %>' id="product_id">
            <input type="hidden" name="name" value='<%= product_name %>' id="product_id">
            <input type="hidden" name="price" value='<%= price %>' id="product_id">
            <div class="click">
                <div class="button1">
                    <input type="submit" value="加入購物車" name="按鈕名稱" style="width:150px;height:50px;" id="addcarbtn">
                </div>
                <div class="button2">
                    <input type="button" value="直接購買" name="按鈕名稱" style="width:150px;height:50px;">
                </div>
            </div>
        </form>
    </div>

    <div class="inform">
        <br>
        <p>-商品資訊-</p>
        <div class="hr1">
            <hr>
        </div>
        <div class="informtext2">
           <p>
            <%= rs.getString("description") %>
           </p>
        </div>
    </div>
    <div class="recommend">
        <div class="rect">
            <div class="title-c">推薦商品</div>
            <div class="title-e">Recommend items</div>
            <hr>
        </div>
        <br>
        <div class="items">
            <%  
            String categoryid = rs.getString("category_id");
            PreparedStatement pst2;
            ResultSet rs2;
            pst2 = conn.prepareStatement("select * from products where category_id = ? and status = 1 ORDER BY RAND() LIMIT 3;");
            pst2.setString(1, categoryid);
            rs2 = pst2.executeQuery();
            while(rs2.next()){
            %>
            <div class="item1">
                <a href='acc1.jsp?id=<%= rs2.getString("id") %>'><img src="../assets/image/top1.jpg" class="it1"></a>
                <p><%= rs2.getString("product_name") %></p>
                <p>$<%= rs2.getString("price") %></p>
            </div>
            <% } %>
        </div>
    </div>

    <div class="rect">
        <div class="title-c">評論區</div>
        <div class="title-e">Comments & Message</div>
        <hr>
    </div>
    <br>
    <div class="comment">
        <div class="memo1">
            <p>-COMMENTS-</p>
        </div>
        <div class="memo2">
            <p>-MESSAGE BOARD-</p>
        </div>
    </div>
    <div class="array">
        <form class="array1" method="post" action="./commentController.jsp">
            <div class="send-block">
                <input class="input-name" type="text" placeholder="NAME" name="name">
            </div>
            <div class="textarea">
                <textarea class="comment-place" rows="12" placeholder="Say Something..." name="content"></textarea>
            </div>
            <div class="rating">
                <input type="radio" name="rating" value="5" id="5"><label for="5">☆</label>
                <input type="radio" name="rating" value="4" id="4"><label for="4">☆</label>
                <input type="radio" name="rating" value="3" id="3"><label for="3">☆</label>
                <input type="radio" name="rating" value="2" id="2"><label for="2">☆</label>
                <input type="radio" name="rating" value="1" id="1"><label for="1">☆</label>
            </div>
            <input type="hidden" name="product_id" value="<%= id %>">
            <div class="buttonsend">
                <button type="submit" class="send">SEND</button>
            </div>
        </form>

        <div class="array1">
            <%
            PreparedStatement pst3;
            ResultSet rs3;
            pst3 = conn.prepareStatement("select * from comments where product_id = ?");
            pst3.setString(1, id);
            rs3 = pst3.executeQuery();
            while(rs3.next()){
            %>
            <div class="c1">
                <div class="ctop">
                    <div class="pro">
                        <img src="../assets/image/profile.png" class="profile"><%= rs3.getString("name")  %>
                    </div>
                    <div class="star">
                        <p>
                            <%
                            int score = rs3.getInt("score");
                            if(score==5){
                                out.print("★★★★★");
                            }else if(score==4){
                                out.print("★★★★☆");
                            }else if(score==3){
                                out.print("★★★☆☆");
                            }else if(score==2){
                                out.print("★★☆☆☆");
                            }else if(score==1){
                                out.print("★☆☆☆☆");
                            }
                            %>
                        </p>
                    </div>
                    <div class="date">
                        <p>2024/01/06</p>
                    </div>
                </div>
                <div class="c1-1">
                    <p><%= rs3.getString("content") %></p>
                </div>
            </div>
            <% } %>
       
           
        </div>
    </div>
    <% } %>
    <footer>
        <div class="last_title">
            <p>Clothes to U</p>
        </div>
        <hr>
        <div class="last">
            <a href="us.jsp">關於我們</a>
            <a href="all.jsp">所有商品</a>
            <a href="contact.jsp">聯絡我們</a>
        </div>
    </footer>

    <script src="../assets/js/togglelmg.js"></script>
    <script src="../assets/js/number.js"></script>

</body>

</html>