<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的订单 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <div class="jj-section mt-3"><h2><em></em>我的订单</h2></div>

    <!-- 按订单状态筛选（FR-10） -->
    <div class="mb-3">
        <a class="jj-btn-outline jj-btn-sm ${empty param.status ? 'jj-btn' : ''}"
           href="${ctx}/order_list.action">全部</a>
        <a class="jj-btn-outline jj-btn-sm ${param.status == 0 ? 'jj-btn' : ''}"
           href="${ctx}/order_list.action?status=0">待付款</a>
        <a class="jj-btn-outline jj-btn-sm ${param.status == 1 ? 'jj-btn' : ''}"
           href="${ctx}/order_list.action?status=1">待发货</a>
        <a class="jj-btn-outline jj-btn-sm ${param.status == 2 ? 'jj-btn' : ''}"
           href="${ctx}/order_list.action?status=2">待收货</a>
        <a class="jj-btn-outline jj-btn-sm ${param.status == 3 ? 'jj-btn' : ''}"
           href="${ctx}/order_list.action?status=3">已完成</a>
        <a class="jj-btn-outline jj-btn-sm ${param.status == 4 ? 'jj-btn' : ''}"
           href="${ctx}/order_list.action?status=4">已取消</a>
    </div>

    <c:choose>
        <c:when test="${empty orderList}">
            <div class="jj-panel text-center py-5">
                <p class="jj-muted">${empty param.status ? '还没有订单，去挑一件非遗文创吧~' : '该状态下暂无订单'}</p>
                <a class="jj-btn" href="${ctx}/product_list.action">去逛逛</a>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach items="${orderList}" var="o">
                <div class="jj-panel mb-3">
                    <div class="d-flex justify-content-between border-bottom pb-2 mb-2"
                         style="font-size:13px;color:#666;">
                        <span>订单号：${o.orderNo}</span>
                        <span>下单时间：<fmt:formatDate value="${o.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/></span>
                    </div>
                    <table class="table jj-table mb-0">
                        <tbody>
                        <tr>
                            <td>
                                共 ${empty o.itemList ? '-' : o.itemList.size()} 件文创商品<br>
                                <span class="jj-muted">收货人：${o.receiver} ${o.phone}</span>
                            </td>
                            <td style="width:120px;">
                                <span class="jj-price">￥${o.totalAmount}</span>
                            </td>
                            <td style="width:100px;">
                                <%-- statusName 是 Orders 实体的辅助属性，直接显示中文状态 --%>
                                <span style="color:#8c2f26;">${o.statusName}</span>
                            </td>
                            <td style="width:180px;" class="text-end">
                                <a href="${ctx}/order_detail.action?orderId=${o.orderId}">订单详情</a><br>
                                <%-- 不同状态显示不同操作 --%>
                                <c:if test="${o.status == 0}">
                                    <a href="${ctx}/order_pay.action?orderId=${o.orderId}" class="jj-btn jj-btn-sm mt-1">模拟支付</a>
                                    <a href="${ctx}/order_cancel.action?orderId=${o.orderId}"
                                       onclick="return confirm('确定取消该订单吗？');" class="jj-muted ms-2">取消</a>
                                </c:if>
                                <c:if test="${o.status == 2}">
                                    <a href="${ctx}/order_confirm.action?orderId=${o.orderId}"
                                       onclick="return confirm('确认已收到货了吗？');" class="jj-btn jj-btn-sm mt-1">确认收货</a>
                                </c:if>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
