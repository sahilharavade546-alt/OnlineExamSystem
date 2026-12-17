<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<base href="${pageContext.request.contextPath}/"><title>Online Examination System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link href="css/style.css" rel="stylesheet"></head><body>
<header><div class="container d-flex justify-content-between"><strong>Online Examination System</strong>
<c:if test="${not empty sessionScope.role}"><span><c:out value="${name}"/> · <a href="logout">Log out</a></span></c:if></div></header>
<main class="container py-4">
<h1 class="h3">Your exams</h1><a class="btn btn-primary mb-3" href="student/exam">Start exam</a>
<table class="table bg-white"><tr><th>Score</th><th>Date</th></tr>
<c:forEach var="x" items="${results}"><tr><td>${x.score}/${x.total}</td><td>${x.taken_at}</td></tr></c:forEach></table>
</main></body></html>
