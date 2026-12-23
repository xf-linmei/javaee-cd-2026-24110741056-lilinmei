<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>注册 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <div class="jj-login-box" style="max-width:480px;">
        <h2>匠 集 · 注 册</h2>
        <s:form action="user_register" method="post">
            <div class="mb-3">
                <s:textfield name="username" cssClass="form-control" placeholder="登录账号（必填）"/>
            </div>
            <div class="mb-3">
                <s:password name="password" cssClass="form-control" placeholder="登录密码（6~20 位）"/>
            </div>
            <div class="mb-3">
                <s:password name="confirmPassword" cssClass="form-control" placeholder="确认密码"/>
            </div>
            <div class="mb-3">
                <s:textfield name="realName" cssClass="form-control" placeholder="真实姓名/昵称"/>
            </div>
            <div class="mb-3">
                <s:textfield name="phone" cssClass="form-control" placeholder="手机号"/>
            </div>
            <div class="mb-3">
                <s:textfield name="email" cssClass="form-control" placeholder="电子邮箱"/>
            </div>
            <button type="submit" class="jj-btn w-100">注 册</button>
        </s:form>
        <div class="text-center mt-3">
            <span class="jj-muted">已有账号？</span>
            <a href="${pageContext.request.contextPath}/user_toLogin.action" style="color:#8c2f26;">去登录</a>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
