<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<base href="${pageContext.request.contextPath}/"><title>Online Examination System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link href="css/style.css" rel="stylesheet"></head><body>
<header><div class="container d-flex justify-content-between"><strong>Online Examination System</strong>
<c:if test="${not empty sessionScope.role}"><span><c:out value="${name}"/> · <a href="logout">Log out</a></span></c:if></div></header>
<main class="container py-4">
<div class="box"><h1 class="h3">Log in</h1><p class="text-primary"><c:out value="${error}"/></p>
<form method="post" action="login"><input type="hidden" name="csrf" value="${csrf}">
<input class="form-control mb-2" type="email" name="email" placeholder="Email" required>
<input class="form-control mb-3" type="password" name="password" placeholder="Password" required>
<button class="btn btn-primary w-100">Log in</button></form>
<p class="mt-3">New student? <a href="register">Register</a></p></div>
</main></body></html>
