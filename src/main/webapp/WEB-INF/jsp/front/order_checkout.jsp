<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>订单结算 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <div class="jj-section mt-3"><h2><em></em>确认订单</h2></div>

    <c:choose>
        <c:when test="${empty checkedCartList}">
            <div class="jj-panel text-center py-5">
                <p class="jj-muted">你还没有勾选要结算的商品</p>
                <a class="jj-btn" href="${ctx}/cart_list.action">返回购物车</a>
            </div>
        </c:when>
        <c:otherwise>
            <%-- 提交到 order_create.action：Action 内部调用 OrderService.createOrder()（Spring 事务） --%>
            <form action="${ctx}/order_create.action" method="post">
                <!-- 收货地址选择 -->
                <div class="jj-panel mb-3">
                    <div class="mb-3" style="font-size:16px;">收货地址</div>
                    <c:choose>
                        <c:when test="${empty addressList}">
                            <div class="jj-error">还没有收货地址，请先
                                <a href="${ctx}/address_list.action" style="color:#a94442;text-decoration:underline;">添加收货地址</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${addressList}" var="a">
                                <div class="form-check mb-2">
                                    <input class="form-check-input" type="radio" name="addressId" id="addr${a.addressId}"
                                           value="${a.addressId}" ${a.isDefault == 1 ? 'checked' : ''}>
                                    <label class="form-check-label" for="addr${a.addressId}">
                                        <b>${a.receiver}</b> ${a.phone}
                                        &nbsp;—&nbsp; ${a.addressDetail}
                                        <c:if test="${a.isDefault == 1}">
                                            <span class="badge" style="background:#8c2f26;">默认</span>
                                        </c:if>
                                    </label>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- 商品清单 -->
                <div class="jj-panel mb-3">
                    <table class="table jj-table mb-0">
                        <thead>
                        <tr>
                            <th>文创商品</th>
                            <th style="width:110px;">单价</th>
                            <th style="width:80px;">数量</th>
                            <th style="width:110px;">小计</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${checkedCartList}" var="c">
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <img src="${ctx}${c.product.mainImage}" style="width:50px;height:50px;object-fit:cover;">
                                        <span class="ms-2">${c.product.productName}</span>
                                    </div>
                                </td>
                                <td>￥${c.product.price}</td>
                                <td>${c.quantity}</td>
                                <td class="jj-price">￥${c.subtotal}</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- 留言与提交 -->
                <div class="jj-panel">
                    <div class="mb-3">
                        <label class="jj-form-label">买家留言：</label>
                        <input type="text" name="remark" class="form-control" placeholder="选填：包装、贺卡等要求">
                    </div>
                    <div class="text-end">
                        <span class="me-3">应付金额：<span class="jj-price" style="font-size:26px;">￥${total}</span></span>
                        <button type="submit" class="jj-btn"
                                onclick="return confirm('确认提交订单吗？');">提交订单</button>
                    </div>
                </div>
            </form>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
