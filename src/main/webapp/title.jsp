<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja"><head><meta charset="UTF-8"><title>最終結果 - 闇鍋ゲーム</title>
<style>body{font-family:sans-serif;background:#fff9eb;color:#29251d;margin:0;padding:2rem}main{max-width:650px;margin:auto;background:white;padding:2rem;border-radius:16px}h1{color:#47341b}a{display:inline-block;padding:1rem 2rem;background:#397d41;color:white;text-decoration:none;border-radius:8px}</style>
</head><body><main><h1>闇鍋ゲーム 最終結果</h1>
<p>3ラウンド合計：<strong><c:out value="${totalScore}" /> 点</strong></p>
<h2>称号：<c:out value="${titleName}" /></h2>
<h3>各ラウンドの得点</h3><ul><c:forEach var="round" items="${player.roundResults}"><li>ラウンド <c:out value="${round.number}" />：<c:out value="${round.score}" /> 点</li></c:forEach></ul>
<a href="${pageContext.request.contextPath}/start">スタート画面へ</a>
</main></body></html>
