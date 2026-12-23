<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改密码 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <div class="row mt-3">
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

        <div class="col-md-9">
            <div class="jj-panel">
                <div class="jj-section" style="margin-top:0;"><h2><em></em>修改密码</h2></div>
                <s:form action="user_updatePassword" method="post">
                    <div class="mb-3 row">
                        <label class="col-sm-2 col-form-label jj-form-label">原密码</label>
                        <div class="col-sm-8">
                            <s:password name="oldPassword" cssClass="form-control"/>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label class="col-sm-2 col-form-label jj-form-label">新密码</label>
                        <div class="col-sm-8">
                            <s:password name="newPassword" cssClass="form-control"/>
                        </div>
                    </div>
                    <div class="mb-3 row">
                        <label class="col-sm-2 col-form-label jj-form-label">确认新密码</label>
                        <div class="col-sm-8">
                            <s:password name="confirmPassword" cssClass="form-control"/>
                        </div>
                    </div>
                    <button type="submit" class="jj-btn">确认修改</button>
                </s:form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
