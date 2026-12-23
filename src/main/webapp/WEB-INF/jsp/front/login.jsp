<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%-- actionError / actionMessage 展示区（登录失败提示）--%>
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <div class="jj-login-box">
        <h2>匠 集 · 登 录</h2>
        <%-- Struts2 表单标签：会自动生成 action 地址，字段通过 OGNL 回显 --%>
        <s:form action="user_login" method="post">
            <div class="mb-3">
                <s:textfield name="username" cssClass="form-control" placeholder="请输入账号"/>
            </div>
            <div class="mb-3">
                <s:password name="password" cssClass="form-control" placeholder="请输入密码"/>
            </div>
            <button type="submit" class="jj-btn w-100">登 录</button>
        </s:form>

        <div class="text-center mt-3">
            <span class="jj-muted">还没有账号？</span>
            <a href="${pageContext.request.contextPath}/user_toRegister.action" style="color:#8c2f26;">立即注册</a>
        </div>

        <%-- 演示账号提示（作业演示用） --%>
        <div class="jj-msg mt-3" style="font-size:12px;">
            演示账号：管理员 <b>admin / 123456</b> &nbsp;|&nbsp; 普通用户 <b>test / 123456</b>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
