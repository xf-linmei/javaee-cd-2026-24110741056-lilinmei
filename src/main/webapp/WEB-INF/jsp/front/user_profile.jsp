<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>个人中心 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <div class="row mt-3">
        <!-- 左侧菜单 -->
        <div class="col-md-3">
            <div class="jj-panel">
                <div class="mb-3" style="font-size:16px;color:#8c2f26;">个人中心</div>
                <ul class="list-unstyled" style="line-height:2.4;">
                    <li><a href="${ctx}/user_profile.action">修改个人信息</a></li>
                    <li><a href="${ctx}/user_toPassword.action">修改密码</a></li>
                    <li><a href="${ctx}/address_list.action">收货地址管理</a></li>
                    <li><a href="${ctx}/order_list.action">我的订单</a></li>
                    <li><a href="${ctx}/collect_list.action">我的收藏</a></li>
                </ul>
            </div>
        </div>

        <!-- 右侧内容 -->
        <div class="col-md-9">
            <div class="jj-panel">
                <div class="jj-section" style="margin-top:0;"><h2><em></em>修改个人信息</h2></div>
                <s:form action="user_updateProfile" method="post">
                    <div class="mb-3 row">
                        <label class="col-sm-2 col-form-label jj-form-label">登录账号</label>
                        <div class="col-sm-10">
                            <%-- 账号不可修改，只读展示 --%>
                            <input type="text" class="form-control" value="${sessionScope.loginUser.username}" readonly>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label class="col-sm-2 col-form-label jj-form-label">姓名</label>
                        <div class="col-sm-10">
                            <s:textfield name="realName" cssClass="form-control" value="%{#session.loginUser.realName}"/>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label class="col-sm-2 col-form-label jj-form-label">手机号</label>
                        <div class="col-sm-10">
                            <s:textfield name="phone" cssClass="form-control" value="%{#session.loginUser.phone}"/>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label class="col-sm-2 col-form-label jj-form-label">邮箱</label>
                        <div class="col-sm-10">
                            <s:textfield name="email" cssClass="form-control" value="%{#session.loginUser.email}"/>
                        </div>
                    </div>
                    <button type="submit" class="jj-btn">保存修改</button>
                </s:form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
