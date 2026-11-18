<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja"><head><meta charset="UTF-8"><title>ラウンド結果 - 闇鍋ゲーム</title>
<style>body{font-family:sans-serif;background:#fff9eb;color:#29251d;margin:0;padding:2rem}main{max-width:650px;margin:auto;background:white;padding:2rem;border-radius:16px}h1{color:#47341b}button{padding:1rem 2rem;background:#397d41;color:white;border:0;border-radius:8px;cursor:pointer}li{margin:.5rem 0}</style>
</head><body><main>
<h1>ラウンド <c:out value="${round.number}" /> の結果</h1>
<p>獲得点数：<strong><c:out value="${score}" /> 点</strong> ／ 目標：<c:out value="${target}" /> 点</p>
<p><c:choose><c:when test="${passed}">目標達成！</c:when><c:otherwise>目標未達成</c:otherwise></c:choose></p>
<h2>成立した役</h2><c:choose><c:when test="${empty matchedRoles}"><p>成立した役はありません。</p></c:when><c:otherwise><ul><c:forEach var="role" items="${matchedRoles}"><li><c:out value="${role.name}" />（<c:out value="${role.score}" /> 点）</li></c:forEach></ul></c:otherwise></c:choose>
<c:choose><c:when test="${round.number lt 3}">
<form method="post" action="${pageContext.request.contextPath}/GameStartServlet"><input type="hidden" name="action" value="nextRound"><button type="submit">次のラウンドへ</button></form>
</c:when><c:otherwise><a href="${pageContext.request.contextPath}/title">最終結果・称号を見る</a></c:otherwise></c:choose>
</main></body></html>
