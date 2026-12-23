<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>收货地址 · 匠集</title>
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
                <div class="jj-section" style="margin-top:0;"><h2><em></em>收货地址管理</h2></div>

                <c:if test="${empty addressList}">
                    <div class="jj-muted mb-3">还没有收货地址，请在下方添加。</div>
                </c:if>

                <c:forEach items="${addressList}" var="a">
                    <div class="border rounded p-3 mb-3" style="border-color:#e6e0d4 !important;">
                        <form action="${ctx}/address_update.action" method="post" class="row g-2 align-items-center">
                            <input type="hidden" name="address.addressId" value="${a.addressId}">
                            <div class="col-md-2">
                                <input type="text" name="address.receiver" value="${a.receiver}" class="form-control form-control-sm">
                            </div>
                            <div class="col-md-3">
                                <input type="text" name="address.phone" value="${a.phone}" class="form-control form-control-sm">
                            </div>
                            <div class="col-md-4">
                                <input type="text" name="address.addressDetail" value="${a.addressDetail}" class="form-control form-control-sm">
                            </div>
                            <div class="col-md-3 text-end">
                                <button class="jj-btn-outline jj-btn-sm">保存</button>
                                <c:if test="${a.isDefault != 1}">
                                    <a class="jj-btn-outline jj-btn-sm" href="${ctx}/address_default.action?addressId=${a.addressId}">设为默认</a>
                                </c:if>
                                <c:if test="${a.isDefault == 1}">
                                    <span class="badge" style="background:#8c2f26;">默认地址</span>
                                </c:if>
                            </div>
                        </form>
                        <div class="text-end mt-1">
                            <a href="${ctx}/address_delete.action?addressId=${a.addressId}"
                               onclick="return confirm('确定删除该地址吗？');" class="jj-muted">删除地址</a>
                        </div>
                    </div>
                </c:forEach>

                <!-- 新增地址表单 -->
                <div class="jj-section"><h2><em></em>新增收货地址</h2></div>
                <form action="${ctx}/address_add.action" method="post" class="row g-2">
                    <div class="col-md-3">
                        <input type="text" name="address.receiver" class="form-control" placeholder="收货人" required>
                    </div>
                    <div class="col-md-3">
                        <input type="text" name="address.phone" class="form-control" placeholder="手机号" required>
                    </div>
                    <div class="col-md-4">
                        <input type="text" name="address.addressDetail" class="form-control" placeholder="详细收货地址" required>
                    </div>
                    <div class="col-md-2">
                        <button class="jj-btn w-100">添加地址</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
