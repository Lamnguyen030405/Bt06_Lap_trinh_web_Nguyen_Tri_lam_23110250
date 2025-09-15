<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thêm video</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h2>Thêm video mới</h2>

        <form role="form" action="${pageContext.request.contextPath}/manager/videos/add" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label for="title">Tiêu đề video:</label>
                <input type="text" class="form-control" id="title" name="title" placeholder="Nhập tiêu đề video" required>
            </div>

            <div class="form-group">
                <label for="description">Mô tả video:</label>
                <textarea class="form-control" id="description" name="description" placeholder="Nhập mô tả video" required></textarea>
            </div>

            <div class="form-group">
                <label for="poster">Ảnh đại diện:</label>
                <input type="file" class="form-control-file" id="poster" name="poster" accept="image/*">
            </div>

            <button type="submit" class="btn btn-success">Thêm</button>
            <a href="${pageContext.request.contextPath}/manager/videos" class="btn btn-secondary">Hủy</a>
        </form>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>