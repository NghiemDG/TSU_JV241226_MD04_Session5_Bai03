<%--
  Created by IntelliJ IDEA.
  User: dogia
  Date: 9/3/2025
  Time: 8:55 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sửa Sinh Viên</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<div class="container">
    <h1 class="title">Sửa Sinh Viên</h1>

    <div class="form-container">
        <form method="post" action="/students/edit" class="edit-form">
            <div class="form-group">
                <label>Tên:</label>
                <input name="studentName" type="text" class="form-input" value="${student.studentName}" required>
            </div>

            <div class="form-group">
                <label>Email:</label>
                <input name="email" type="text" class="form-input" value="${student.email}" required>
            </div>

            <div class="form-group">
                <label>Ngày Sinh:</label>
                <input name="birthday" type="text" class="form-input" value="${student.birthday}" required>
            </div>

            <div class="form-group">
                <label>Điểm Trung Bình:</label>
                <input name="avgMark" type="text" class="form-input" value="${student.avgMark}" required>
            </div>
            <input type="hidden" name="id" value="${student.id}">
            <div class="form-actions">
                <button type="submit" class="btn-update">Cập Nhật</button>
            </div>
        </form>
    </div>

    <div class="back-link">
        <a href="/students" class="link-back">Quay lại danh sách</a>
    </div>
</div>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background-color: #e9ecef;
        color: #333;
        line-height: 1.6;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
    }

    .container {
        width: 100%;
        max-width: 500px;
    }

    .title {
        text-align: center;
        color: #495057;
        margin-bottom: 30px;
        font-size: 2em;
        font-weight: 500;
    }

    .form-container {
        background-color: white;
        padding: 40px 30px;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        margin-bottom: 20px;
    }

    .edit-form {
        width: 100%;
    }

    .form-group {
        margin-bottom: 25px;
    }

    .form-group label {
        display: block;
        margin-bottom: 8px;
        color: #6c757d;
        font-weight: 500;
        font-size: 14px;
    }

    .form-input {
        width: 100%;
        padding: 12px 15px;
        border: 1px solid #ced4da;
        border-radius: 4px;
        font-size: 14px;
        transition: border-color 0.3s ease;
        background-color: #fff;
    }

    .form-input:focus {
        outline: none;
        border-color: #80bdff;
    }

    .form-actions {
        text-align: left;
        margin-top: 30px;
    }

    .btn-update {
        background-color: #28a745;
        color: white;
        border: none;
        padding: 12px 25px;
        border-radius: 4px;
        cursor: pointer;
        font-size: 14px;
        font-weight: 500;
        transition: background-color 0.3s ease;
        min-width: 100px;
        width: 100%;
    }

    .btn-update:hover {
        background-color: #218838;
    }

    .btn-update:active {
        background-color: #1e7e34;
    }

    .back-link {
        text-align: center;
    }

    .link-back {
        color: #007bff;
        text-decoration: none;
        font-size: 14px;
        transition: color 0.3s ease;
    }

    .link-back:hover {
        color: #0056b3;
        text-decoration: underline;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        body {
            padding: 15px;
        }

        .container {
            max-width: 100%;
        }

        .title {
            font-size: 1.5em;
            margin-bottom: 20px;
        }

        .form-container {
            padding: 25px 20px;
        }

        .form-input {
            padding: 10px 12px;
        }

        .btn-update {
            padding: 10px 20px;
        }
    }

    @media (max-width: 480px) {
        .form-container {
            padding: 20px 15px;
        }

        .title {
            font-size: 1.3em;
        }
    }

    /* Custom placeholder styles */
    .form-input::placeholder {
        color: #adb5bd;
        opacity: 1;
    }
</style>
</body>
</html>