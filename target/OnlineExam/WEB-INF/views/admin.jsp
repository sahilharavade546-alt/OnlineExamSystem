<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<base href="${pageContext.request.contextPath}/"><title>Online Examination System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link href="css/style.css" rel="stylesheet"></head><body>
<header><div class="container d-flex justify-content-between"><strong>Online Examination System</strong>
<c:if test="${not empty sessionScope.role}"><span><c:out value="${name}"/> · <a href="logout">Log out</a></span></c:if></div></header>
<main class="container py-4">
<h1 class="h3">${empty e ? 'Add question' : 'Update question'}</h1>
<form method="post" action="admin" class="mb-4"><input type="hidden" name="csrf" value="${csrf}"><input type="hidden" name="id" value="${e.id}">
<textarea class="form-control mb-2" name="text" placeholder="Question" maxlength="500" required><c:out value="${e.text}"/></textarea>
<c:forTokens items="a,b,c,d" delims="," var="k"><input class="form-control mb-2" name="${k}" value="<c:out value='${e[k]}'/>" placeholder="Option ${k}" maxlength="200" required></c:forTokens>
<select class="form-select mb-2" name="answer"><c:forTokens items="a,b,c,d" delims="," var="k"><option value="${k}" ${e.answer == k ? 'selected' : ''}>Correct: ${k}</option></c:forTokens></select>
<button class="btn btn-primary">Save question</button></form>
<h2 class="h4">Questions</h2><table class="table bg-white">
<c:forEach var="x" items="${questions}"><tr><td><c:out value="${x.text}"/></td><td class="text-end text-nowrap"><a class="btn btn-sm btn-outline-primary" href="admin?edit=${x.id}">Edit</a>
<form class="d-inline" method="post" action="admin" onsubmit="return confirm('Delete this question?')"><input type="hidden" name="csrf" value="${csrf}"><input type="hidden" name="id" value="${x.id}"><button class="btn btn-sm btn-outline-danger" name="action" value="delete">Delete</button></form></td></tr></c:forEach></table>
<h2 class="h4">Student results</h2><div class="table-responsive"><table class="table bg-white"><tr><th>Name</th><th>Email</th><th>Score</th><th>Date</th></tr>
<c:forEach var="x" items="${results}"><tr><td><c:out value="${x.name}"/></td><td><c:out value="${x.email}"/></td><td>${x.score}/${x.total}</td><td>${x.taken_at}</td></tr></c:forEach></table></div>
</main></body></html>
