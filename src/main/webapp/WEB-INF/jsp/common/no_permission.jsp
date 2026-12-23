<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%--
  无权限访问页：非管理员访问 /admin/** 时由 AdminInterceptor 返回 "noPermission" 转发到本页
--%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>无权限访问 · 匠集</title>
    <style>
        body { margin: 0; font-family: "Microsoft YaHei", sans-serif; background: #f6f4ef; color: #3c3c3c; }
        .box { max-width: 560px; margin: 130px auto; background: #fff; border: 1px solid #e6e0d4;
               border-radius: 8px; padding: 40px; text-align: center; }
        h1 { color: #8c2f26; font-size: 24px; letter-spacing: 4px; margin: 0 0 16px; }
        p { color: #777; font-size: 14px; line-height: 1.9; }
        a.btn { display: inline-block; margin-top: 20px; padding: 10px 26px; background: #8c2f26;
                color: #fff; text-decoration: none; border-radius: 4px; }
    </style>
</head>
<body>
<div class="box">
    <h1>无 权 限 访 问</h1>
    <p>
        当前登录账号不是管理员，无法进入后台管理系统。<br/>
        请使用管理员账号（<b>admin / 123456</b>）登录后重试。
    </p>
    <p style="font-size:13px;color:#999;">
        <%-- 用 OGNL 从 session 中读取当前登录用户，演示 OGNL 读取域对象 --%>
        <s:if test="#session.loginUser != null">
            当前登录用户：<s:property value="#session.loginUser.username"/>
        </s:if>
        <s:else>当前尚未登录</s:else>
    </p>
    <a class="btn" href="${pageContext.request.contextPath}/index.action">返回首页</a>
</div>
</body>
</html>
