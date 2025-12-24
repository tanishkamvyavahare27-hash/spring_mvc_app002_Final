<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body style="background:#FFE4E1; font-family:Segoe UI, sans-serif;">

<div class="modal fade" id="errorModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content" style="border-radius:15px;">
      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title">❌ Error</h5>
      </div>
      <div class="modal-body text-center">
        <p style="font-size:16px; color:#333;">
          <%= request.getAttribute("errormsg") != null ? request.getAttribute("errormsg") : "Something went wrong!" %>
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
  window.onload = function() {
    var errorModal = new bootstrap.Modal(document.getElementById('errorModal'));
    errorModal.show();
  }
</script>

</body>
</html>
