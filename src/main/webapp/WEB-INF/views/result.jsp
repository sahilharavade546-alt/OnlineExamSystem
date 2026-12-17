<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<base href="${pageContext.request.contextPath}/"><title>Online Examination System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link href="css/style.css" rel="stylesheet"></head><body>
<header><div class="container d-flex justify-content-between"><strong>Online Examination System</strong>
<c:if test="${not empty sessionScope.role}"><span><c:out value="${name}"/> · <a href="logout">Log out</a></span></c:if></div></header>
<main class="container py-4">
<h1>Score: ${score} / ${review.size()}</h1>
<c:forEach var="x" items="${review}" varStatus="n"><div class="q ${x.chosen == x.answer ? 'right' : 'wrong'}"><p class="fw-bold">${n.count}. <c:out value="${x.text}"/></p>
<div>Your answer: <c:choose><c:when test="${empty x.chosen}">Not answered</c:when><c:otherwise><c:out value="${x[x.chosen]}"/></c:otherwise></c:choose></div>
<div>Correct answer: <c:out value="${x[x.answer]}"/></div></div></c:forEach>
<a href="student">Back to your exams</a>
</main></body></html>
