<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>TMV Bank - Account Records</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Bootstrap 5 -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body {
      background: linear-gradient(135deg, #e6ccff, #f9c5d1, #d8bfd8);
      font-family: 'Segoe UI', sans-serif;
      padding-top: 30px;
    }
    .container {
      background: #fff;
      padding: 15px 20px;
      border-radius: 12px;
      box-shadow: 0 6px 15px rgba(0,0,0,0.12);
      max-width: 95%;
    }
    h2 {
      text-align: center;
      color: #4b0082;
      font-weight: bold;
      margin-bottom: 20px;
      font-size: 1.6rem;
    }
    .table thead th {
      background: linear-gradient(to right, #b388eb, #f9c5d1);
      color: white;
      font-size: 15px;
      font-weight: 700; /* extra bold for headers */
      text-align: center; /* center header text */
    }
    .table td {
      font-size: 14px;
      font-weight: 600; /* bold data cells */
      color: #4b0082;
      text-align: center; /* center align data */
      vertical-align: middle;
      padding: 6px;
    }
    .btn-edit {
      background: #b388eb;
      color: white;
      border-radius: 6px;
      padding: 4px 10px;
      font-size: 13px;
      font-weight: bold;
      transition: 0.3s;
    }
    .btn-edit:hover {
      background: #7b1fa2;
      color: #fff;
    }
  </style>
</head>
<body>

<div class="container">
  <h2>TMV Bank of India - Account Records</h2>
  <div class="table-responsive">
    <table class="table table-sm table-bordered table-hover align-middle">
      <thead>
        <tr>
          <th>Account ID</th>
          <th>Accountant Name</th>
          <th>Balance</th>
          <th>Address</th>
          <th>Date Of Creation</th>
          <th>Account Type</th>
          <th>Minimum Balance</th>
          <th>Status</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach items="${account}" var="a">
          <tr>
            <td>${a.id}</td>
            <td>${a.name}</td>
            <td>${a.bal}</td>
            <td>${a.address}</td>
            <td>${a.date_of_creation}</td>
            <td>${a.accType}</td>
            <td>${a.min_balance}</td>
            <td>
              <c:choose>
                <c:when test="${a.status == 'inactive'}">
                  <span class="text-danger fw-bold">${a.status}</span>
                </c:when>
                <c:otherwise>
                  ${a.status}
                </c:otherwise>
              </c:choose>
            </td>
            <td>
              <a class="btn-edit" href="update-form?id=${a.id}">Edit</a>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>
  </div>
</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
