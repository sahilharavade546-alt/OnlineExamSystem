<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<base href="${pageContext.request.contextPath}/"><title>Online Examination System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link href="css/style.css" rel="stylesheet"></head><body>
<header><div class="container d-flex justify-content-between"><strong>Online Examination System</strong>
<c:if test="${not empty sessionScope.role}"><span><c:out value="${name}"/> · <a href="logout">Log out</a></span></c:if></div></header>
<main class="container py-4">
<div class="box"><h1 class="h3">Student registration</h1><p class="text-danger"><c:out value="${error}"/></p>
<form method="post" action="register"><input type="hidden" name="csrf" value="${csrf}">
<input class="form-control mb-2" name="name" placeholder="Full name" maxlength="80" required>
<input class="form-control mb-2" type="email" name="email" placeholder="Email" required>
<input class="form-control mb-3" type="password" name="password" placeholder="Password (6+ characters)" minlength="6" required>
<button class="btn btn-primary w-100">Register</button></form>
<p class="mt-3"><a href="login">Back to log in</a></p></div>
</main></body></html>
