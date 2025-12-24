<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Success</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body style="background:#E6E6FA; font-family:Segoe UI, sans-serif;">

<!-- Bootstrap Modal -->
<div class="modal fade" id="successModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content" style="border-radius:15px;">
      <div class="modal-header bg-success text-white">
        <h5 class="modal-title">✅ Success</h5>
      </div>
      <div class="modal-body text-center">
        <p style="font-size:16px; color:#333;">
          <%= request.getAttribute("msg") != null ? request.getAttribute("msg") : "Operation Successful!" %>
        </p>
      </div>
      <div class="modal-footer d-flex justify-content-between">
        <a href="<%= request.getContextPath() %>/" class="btn btn-primary">Go to My Account</a>
        <a href="<%= request.getContextPath() %>/logout" class="btn btn-danger">Logout</a>
      </div>
    </div>
  </div>
</div>

<script>
  // Show modal on page load
  window.onload = function() {
    var successModal = new bootstrap.Modal(document.getElementById('successModal'));
    successModal.show();
  }
</script>

</body>
</html>
