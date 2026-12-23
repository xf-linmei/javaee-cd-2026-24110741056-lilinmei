<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的购物车 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <div class="jj-section mt-3"><h2><em></em>我的购物车</h2></div>

    <c:choose>
        <c:when test="${empty cartList}">
            <div class="jj-panel text-center py-5">
                <p class="jj-muted">购物车还是空的，去挑一件心仪的非遗文创吧~</p>
                <a class="jj-btn" href="${ctx}/product_list.action">去逛逛</a>
            </div>
        </c:when>
        <c:otherwise>
            <!-- 全选 / 全不选：批量勾选当前用户购物车 -->
            <div class="mb-2">
                <a class="jj-btn-outline jj-btn-sm"
                   href="${ctx}/cart_checkAll.action?checked=1">全选</a>
                <a class="jj-btn-outline jj-btn-sm ms-1"
                   href="${ctx}/cart_checkAll.action?checked=0">全不选</a>
                <span class="jj-muted ms-2">勾选商品后金额自动计入结算</span>
            </div>

            <table class="table jj-table">
                <thead>
                <tr>
                    <th style="width:60px;">选择</th>
                    <th>文创商品</th>
                    <th style="width:110px;">单价</th>
                    <th style="width:150px;">数量</th>
                    <th style="width:110px;">小计</th>
                    <th style="width:80px;">操作</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${cartList}" var="c">
                    <tr>
                        <td>
                            <!-- 勾选 / 取消勾选：checked=1 表示参与结算 -->
                            <a href="${ctx}/cart_check.action?cartId=${c.cartId}&checked=${c.checked == 1 ? 0 : 1}"
                               style="font-size:20px;color:${c.checked == 1 ? '#8c2f26' : '#bbb'};">
                                ${c.checked == 1 ? '☑' : '☐'}
                            </a>
                        </td>
                        <td>
                            <div class="d-flex align-items-center">
                                <img src="${ctx}${c.product.mainImage}" style="width:60px;height:60px;object-fit:cover;">
                                <div class="ms-2">
                                    <a href="${ctx}/product_detail.action?productId=${c.productId}">${c.product.productName}</a>
                                    <div class="jj-muted">库存 ${c.product.stock} 件</div>
                                </div>
                            </div>
                        </td>
                        <td>￥${c.product.price}</td>
                        <td>
                            <form class="d-flex" action="${ctx}/cart_update.action" method="post">
                                <input type="hidden" name="cartId" value="${c.cartId}">
                                <input type="number" name="quantity" value="${c.quantity}" min="1"
                                       max="${c.product.stock}" class="form-control form-control-sm" style="width:70px;">
                                <button class="jj-btn-outline jj-btn-sm ms-1">修改</button>
                            </form>
                        </td>
                        <td class="jj-price">￥${c.subtotal}</td>
                        <td>
                            <a href="${ctx}/cart_delete.action?cartId=${c.cartId}"
                               onclick="return confirm('确定从购物车移除吗？');">删除</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>

            <!-- 合计与结算：total 是 Service 计算出的已勾选商品总金额 -->
            <div class="jj-panel d-flex justify-content-between align-items-center">
                <div>
                    已选商品合计：<span class="jj-price" style="font-size:24px;">￥${total}</span>
                </div>
                <div>
                    <a class="jj-btn-outline me-2" href="${ctx}/product_list.action">继续购物</a>
                    <a class="jj-btn" href="${ctx}/order_checkout.action">去结算</a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
