<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<!DOCTYPE html>
<html>
<head>
<title>Danh sách video</title>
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
    word-wrap: break-word; /* Đảm bảo nội dung dài sẽ ngắt dòng */
    max-width: 200px; /* Giới hạn chiều rộng cột */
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
    <h2 style="text-align: center;">Danh sách video</h2>

    <div style="width: 80%; margin: 10px auto; text-align: right;">
        <a href="<c:url value='/manager/videos/add' />"
           style="padding: 8px 16px; background-color: #28a745; color: white; border-radius: 5px; text-decoration: none;">
            + Thêm video </a>
    </div>

    <div style="width: 80%; margin: 20px auto 10px auto; text-align: right;">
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
                        <th>Ảnh đại diện</th>
                        <th>Tiêu đề video</th>
                        <th>Mô tả</th>
                        <th>Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${videoList}" var="video" varStatus="STT">
                        <tr>
                            <td>${STT.index + 1}</td>
                            <td><c:url value="/image?fname=${video.poster}" var="imgUrl" />
                                <c:choose>
                                    <c:when test="${not empty video.poster}">
                                        <img src="${imgUrl}" alt="poster"
                                             class="img-fluid img-thumbnail"
                                             style="max-width: 80px; max-height: 60px;" />
                                    </c:when>
                                    <c:otherwise>
                                        <img src="<c:url value='/path/to/default-image.jpg' />"
                                             alt="default poster" class="img-fluid img-thumbnail"
                                             style="max-width: 80px; max-height: 60px;" />
                                    </c:otherwise>
                                </c:choose></td>
                            <td>${video.title}</td>
                            <td>${video.description}</td>
                            <td><a
                                href="<c:url value='/manager/videos/edit?id=${video.videoid}' />">Sửa</a>
                                | <a
                                href="<c:url value='/manager/videos/delete?id=${video.videoid}' />"
                                onclick="return confirm('Bạn có chắc chắn muốn xóa?')">Xóa</a></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
    <!-- PHÂN TRANG -->
    <div class="pagination">
        <c:if test="${videos.totalPages > 1}">
            <c:forEach begin="0" end="${videos.totalPages - 1}" var="i">
                <c:choose>
                    <c:when test="${i == videos.number}">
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