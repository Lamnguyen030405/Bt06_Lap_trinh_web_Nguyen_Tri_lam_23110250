<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sửa video</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2>Sửa video</h2>

    <c:url value="/manager/videos/edit" var="editUrl" />

    <form action="${editUrl}" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="${video.videoid}" />

        <div class="form-group">
            <label for="title">Tiêu đề video:</label>
            <input type="text" class="form-control" id="title" name="title" value="${video.title}" required />
        </div>

        <div class="form-group">
            <label for="description">Mô tả video:</label>
            <textarea class="form-control" id="description" name="description" required>${video.description}</textarea>
        </div>

        <div class="form-group">
            <label>Ảnh hiện tại:</label><br />
            <c:url value="/image?fname=${video.poster}" var="imgUrl" />
            <img src="${imgUrl}" alt="Ảnh đại diện" width="150" class="img-thumbnail mb-2" />
        </div>

        <div class="form-group">
            <label for="poster">Chọn ảnh mới (nếu muốn thay đổi):</label>
            <input type="file" class="form-control-file" id="poster" name="poster" accept="image/*" />
        </div>

        <button type="submit" class="btn btn-success">Cập nhật</button>
        <button type="reset" class="btn btn-secondary">Làm lại</button>
    </form>

    <c:if test="${not empty error}">
        <div class="alert alert-danger mt-3">${error}</div>
    </c:if>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>