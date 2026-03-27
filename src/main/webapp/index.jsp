<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Danh sách khách hàng</title>
    <style>
        body { font-family: Arial; background: #f5f5f5; }
        .container {
            width: 80%;
            margin: 30px auto;
            background: white;
            padding: 20px;
            box-shadow: 0 0 10px #ccc;
        }
        h2 { text-align: center; }
        table { width: 100%; border-collapse: collapse; }
        th, td {
            padding: 15px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }
        img {
            width: 80px;
            height: 80px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Danh sách khách hàng</h2>

    <%
        List<Map<String, String>> list = new ArrayList<>();

        Map<String, String> c1 = new HashMap<>();
        c1.put("name", "Mai Văn Hoàn");
        c1.put("dob", "1983-08-20");
        c1.put("address", "Hà Nội");
        c1.put("img", "images/img1.jpg");
        list.add(c1);

        Map<String, String> c2 = new HashMap<>();
        c2.put("name", "Nguyễn Văn Nam");
        c2.put("dob", "1983-08-21");
        c2.put("address", "Bắc Giang");
        c2.put("img", "images/img2.jpg");
        list.add(c2);

        Map<String, String> c3 = new HashMap<>();
        c3.put("name", "Nguyễn Thái Hòa");
        c3.put("dob", "1983-08-22");
        c3.put("address", "Nam Định");
        c3.put("img", "images/img3.jpg");
        list.add(c3);

        Map<String, String> c4 = new HashMap<>();
        c4.put("name", "Trần Đăng Khoa");
        c4.put("dob", "1983-08-17");
        c4.put("address", "Hà Tây");
        c4.put("img", "images/img4.jpg");
        list.add(c4);

        Map<String, String> c5 = new HashMap<>();
        c5.put("name", "Nguyễn Đình Thi");
        c5.put("dob", "1983-08-19");
        c5.put("address", "Hà Nội");
        c5.put("img", "images/img5.jpg");
        list.add(c5);

        request.setAttribute("customers", list);
    %>

    <table>
        <tr>
            <th>Tên</th>
            <th>Ngày sinh</th>
            <th>Địa chỉ</th>
            <th>Ảnh</th>
        </tr>

        <c:forEach var="c" items="${customers}">
            <tr>
                <td>${c.name}</td>
                <td>${c.dob}</td>
                <td>${c.address}</td>
                <td><img src="${c.img}"/></td>
            </tr>
        </c:forEach>

    </table>
</div>

</body>
</html>