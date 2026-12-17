<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<base href="${pageContext.request.contextPath}/"><title>Online Examination System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link href="css/style.css" rel="stylesheet"></head><body>
<header><div class="container d-flex justify-content-between"><strong>Online Examination System</strong>
<c:if test="${not empty sessionScope.role}"><span><c:out value="${name}"/> · <a href="logout">Log out</a></span></c:if></div></header>
<main class="container py-4">
<h1 class="h3">Answer the questions</h1>
<c:if test="${empty questions}"><p>No questions have been added yet.</p></c:if>
<form method="post" action="student/exam"><input type="hidden" name="csrf" value="${csrf}">
<c:forEach var="x" items="${questions}" varStatus="n"><fieldset class="q"><p class="fw-bold">${n.count}. <c:out value="${x.text}"/></p>
<c:forTokens items="a,b,c,d" delims="," var="k"><label class="d-block"><input type="radio" name="q${x.id}" value="${k}"> <c:out value="${x[k]}"/></label></c:forTokens></fieldset></c:forEach>
<c:if test="${not empty questions}"><button class="btn btn-primary">Submit exam</button></c:if></form>
</main></body></html>
