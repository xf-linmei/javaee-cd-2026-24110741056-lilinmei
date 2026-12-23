<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>订单详情 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <div class="jj-section mt-3"><h2><em></em>订单详情</h2></div>

    <div class="jj-panel">
        <!-- 订单基本信息 -->
        <div class="row">
            <div class="col-md-8">
                <p>订单编号：<b>${order.orderNo}</b></p>
                <p>订单状态：<span style="color:#8c2f26;font-size:16px;">${order.statusName}</span></p>
                <p>下单时间：<fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/></p>
                <c:if test="${not empty order.payTime}">
                    <p>支付时间：<fmt:formatDate value="${order.payTime}" pattern="yyyy-MM-dd HH:mm:ss"/></p>
                </c:if>
                <c:if test="${not empty order.sendTime}">
                    <p>发货时间：<fmt:formatDate value="${order.sendTime}" pattern="yyyy-MM-dd HH:mm:ss"/></p>
                </c:if>
                <c:if test="${not empty order.finishTime}">
                    <p>完成时间：<fmt:formatDate value="${order.finishTime}" pattern="yyyy-MM-dd HH:mm:ss"/></p>
                </c:if>
            </div>
            <div class="col-md-4">
                <p>收货人：${order.receiver}</p>
                <p>联系电话：${order.phone}</p>
                <p>收货地址：${order.addressDetail}</p>
                <p>买家留言：${empty order.remark ? '无' : order.remark}</p>
            </div>
        </div>

        <!-- 订单明细 -->
        <table class="table jj-table mt-3">
            <thead>
            <tr>
                <th>文创商品</th>
                <th style="width:110px;">单价</th>
                <th style="width:80px;">数量</th>
                <th style="width:110px;">小计</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${order.itemList}" var="item">
                <tr>
                    <td>
                        <div class="d-flex align-items-center">
                            <img src="${ctx}${item.productImage}" style="width:50px;height:50px;object-fit:cover;background:#eee;">
                            <span class="ms-2">${item.productName}</span>
                        </div>
                    </td>
                    <td>￥${item.price}</td>
                    <td>${item.quantity}</td>
                    <td class="jj-price">￥${item.subtotal}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <div class="text-end">
            订单总金额：<span class="jj-price" style="font-size:26px;">￥${order.totalAmount}</span>
        </div>
        <div class="mt-3">
            <a class="jj-btn-outline" href="${ctx}/order_list.action">返回订单列表</a>
            <c:if test="${order.status == 0}">
                <a class="jj-btn" href="${ctx}/order_pay.action?orderId=${order.orderId}">模拟支付</a>
            </c:if>
            <c:if test="${order.status == 2}">
                <a class="jj-btn" href="${ctx}/order_confirm.action?orderId=${order.orderId}"
                   onclick="return confirm('确认已收到货了吗？');">确认收货</a>
            </c:if>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
