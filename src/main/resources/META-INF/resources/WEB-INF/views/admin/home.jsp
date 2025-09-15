<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Home</title>
</head>
<body>
	<title>Admin Home</title>

	<h2>Trang chủ của admin</h2>

	<!-- Nút Logout -->
	<form action="${pageContext.request.contextPath}/logout" method="get"
		style="display: inline;">
		<button type="submit">Đăng xuất</button>
	</form>

	<!-- Nút Xem list Category -->
	<form action="${pageContext.request.contextPath}/admin/categories"
		method="get" style="display: inline;">
		<button type="submit">Category</button>
	</form>
	
	<!-- Nút Xem list Video -->
	<form action="${pageContext.request.contextPath}/admin/videos"
		method="get" style="display: inline;">
		<button type="submit">Video</button>
	</form>

	<!-- Nút xem profile -->
	<form action="${pageContext.request.contextPath}/admin/profile"
		method="get" style="display: inline;">
		<button type="submit">Profile</button>
	</form>
	
</body>
</html>