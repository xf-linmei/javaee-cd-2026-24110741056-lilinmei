<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>经营概览 · 匠集后台</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/admin_head.jsp" %>

<div class="jj-admin-title">经营概览</div>

<!-- 三项关键指标（FR-17） -->
<div class="row g-3 mb-4">
    <div class="col-md-4">
        <div class="jj-panel p-3">
            <div class="jj-muted">订单总数</div>
            <div style="font-size:30px;color:#8c2f26;font-weight:bold;">${orderCount}</div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="jj-panel p-3">
            <div class="jj-muted">销售额（已支付）</div>
            <div style="font-size:30px;color:#8c2f26;font-weight:bold;">
                ￥<fmt:formatNumber value="${salesAmount}" pattern="#,##0.00"/>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="jj-panel p-3">
            <div class="jj-muted">低库存商品（≤ ${lowStockThreshold} 件）</div>
            <div style="font-size:30px;color:${lowStockCount > 0 ? '#c0392b' : '#8c2f26'};font-weight:bold;">
                ${lowStockCount}
            </div>
            <a href="${ctx}/admin/product_list.action" class="jj-muted">去查看商品 →</a>
        </div>
    </div>
</div>

<!-- 最近订单 -->
<div class="jj-admin-box">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <strong>最近订单</strong>
        <a href="${ctx}/admin/order_list.action" class="jj-muted">查看全部订单 →</a>
    </div>
    <table class="table table-bordered jj-table">
        <thead>
        <tr>
            <th>订单号</th>
            <th>下单用户</th>
            <th>金额</th>
            <th>状态</th>
            <th>下单时间</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${recentOrders}" var="o">
            <tr>
                <td><a href="${ctx}/admin/order_detail.action?orderId=${o.orderId}">${o.orderNo}</a></td>
                <td>${o.userName}</td>
                <td class="jj-price">￥${o.totalAmount}</td>
                <td style="color:#8c2f26;">${o.statusName}</td>
                <td><fmt:formatDate value="${o.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
            </tr>
        </c:forEach>
        <c:if test="${empty recentOrders}">
            <tr>
                <td colspan="5" class="text-center jj-muted py-4">暂无订单</td>
            </tr>
        </c:if>
        </tbody>
    </table>
</div>

<%@ include file="/WEB-INF/jsp/common/admin_foot.jsp" %>
</body>
</html>
