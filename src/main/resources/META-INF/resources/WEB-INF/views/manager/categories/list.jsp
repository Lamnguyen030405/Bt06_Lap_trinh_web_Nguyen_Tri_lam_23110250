<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<!DOCTYPE html>
<html>
<head>
<title>Danh sách danh mục</title>
<style>
table {
	width: 80%;
	margin: auto;
	border-collapse: collapse;
}

th, td {
	padding: 10px;
	border: 1px solid #ccc;
	text-align: center;
}

.pagination {
	margin: 20px auto;
	text-align: center;
}

.pagination a {
	margin: 0 5px;
	text-decoration: none;
}

.pagination strong {
	color: red;
}
</style>
</head>
<body>
	<h2 style="text-align: center;">Danh sách danh mục</h2>

	<div style="width: 80%; margin: 10px auto; text-align: right;">
		<a href="<c:url value='/manager/categories/add' />"
			style="padding: 8px 16px; background-color: #28a745; color: white; border-radius: 5px; text-decoration: none;">
			+ Thêm danh mục </a>
	</div>

	<div
		style="width: 80%; margin: 20px auto 10px auto; text-align: right;">
		<a href="<c:url value='/manager/home' />"
			style="padding: 8px 16px; background-color: #28a745; color: white; border-radius: 5px; text-decoration: none;">
			Quay lại </a>
	</div>

	<c:if test="${not empty sessionScope.message}">
		<div style="text-align: center; color: red; font-weight: bold;">
			${sessionScope.message}</div>
		<c:remove var="message" scope="session" />
	</c:if>

	<!-- Wrap table trong Bootstrap classes để responsive -->
	<div class="container">
		<div class="table-responsive">
			<table class="table table-bordered table-striped">
				<thead class="table-dark">
					<tr>
						<th>STT</th>
						<th>Ảnh Icon</th>
						<th>Tên danh mục</th>
						<th>Hành động</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach items="${cateList}" var="cate" varStatus="STT">
						<tr>
							<td>${STT.index + 1}</td>
							<td><c:url value="/image?fname=${cate.icon}" var="imgUrl" />
								<c:choose>
									<c:when test="${not empty cate.icon}">
										<img src="${imgUrl}" alt="icon"
											class="img-fluid img-thumbnail"
											style="max-width: 80px; max-height: 60px;" />
									</c:when>
									<c:otherwise>
										<img src="<c:url value='/path/to/default-image.jpg' />"
											alt="default icon" class="img-fluid img-thumbnail"
											style="max-width: 80px; max-height: 60px;" />
									</c:otherwise>
								</c:choose></td>
							<td>${cate.catename}</td>
							<td><a
								href="<c:url value='/manager/categories/edit?id=${cate.cateid}' />">Sửa</a>
								| <a
								href="<c:url value='/manager/categories/delete?id=${cate.cateid}' />"
								onclick="return confirm('Bạn có chắc chắn muốn xóa?')">Xóa</a></td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</div>
	</div>
	<!-- PHÂN TRANG -->
	<div class="pagination">
		<c:if test="${categories.totalPages > 1}">
			<c:forEach begin="0" end="${categories.totalPages - 1}" var="i">
				<c:choose>
					<c:when test="${i == categories.number}">
						<strong>${i + 1}</strong>
					</c:when>
					<c:otherwise>
						<a href="?page=${i}">${i + 1}</a>
					</c:otherwise>
				</c:choose>
			</c:forEach>
		</c:if>
	</div>
</body>
</html>
