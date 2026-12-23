<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品详情 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>

<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <div class="jj-panel mt-3">
        <div class="row">
            <!-- 左侧：主图 + 多张详情图 -->
            <div class="col-md-5">
                <img id="mainImg" class="jj-detail-img" src="${ctx}${product.mainImage}" alt="${product.productName}">
                <div class="jj-thumb-list">
                    <img src="${ctx}${product.mainImage}" onclick="document.getElementById('mainImg').src=this.src">
                    <%-- detailImageList 是 Product 实体中的辅助属性：把逗号分隔的详情图切成 List --%>
                    <c:forEach items="${product.detailImageList}" var="img">
                        <img src="${ctx}${img}" onclick="document.getElementById('mainImg').src=this.src">
                    </c:forEach>
                </div>
            </div>

            <!-- 右侧：商品信息与操作 -->
            <div class="col-md-7">
                <h3 class="jj-detail-title">${product.productName}</h3>
                <p class="jj-muted">分类：${product.categoryName} &nbsp;|&nbsp; 已售 ${product.sales} 件
                    &nbsp;|&nbsp; 库存 ${product.stock} 件
                    <c:if test="${product.lowStock}">
                        &nbsp;|&nbsp; <span style="color:#c0392b;font-weight:bold;">仅剩 ${product.stock} 件</span>
                    </c:if>
                </p>

                <div class="jj-buy-box">
                    <span class="jj-muted">价格：</span>
                    <span class="jj-price" style="font-size:28px;">￥${product.price}</span>
                </div>

                <!-- 加入购物车：数量 + 提交到 cart_add.action -->
                <form class="row g-2 align-items-center" action="${ctx}/cart_add.action" method="post">
                    <input type="hidden" name="productId" value="${product.productId}">
                    <div class="col-auto">
                        <span class="jj-form-label">数量：</span>
                    </div>
                    <div class="col-auto">
                        <input type="number" name="quantity" class="form-control" value="1" min="1"
                               max="${product.stock}" style="width:90px;">
                    </div>
                    <div class="col-auto">
                        <button type="submit" class="jj-btn" ${product.stock == 0 ? 'disabled' : ''}>
                            ${product.stock == 0 ? '已售罄' : '加入购物车'}
                        </button>
                    </div>
                    <div class="col-auto">
                        <!-- 收藏 / 取消收藏 -->
                        <c:choose>
                            <c:when test="${collected}">
                                <a class="jj-btn-outline" href="${ctx}/collect_delete.action?productId=${product.productId}">已收藏（点击取消）</a>
                            </c:when>
                            <c:otherwise>
                                <a class="jj-btn-outline" href="${ctx}/collect_add.action?productId=${product.productId}">收藏文创</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </form>
                <div class="mt-3 jj-muted">提示：未登录时点击会先跳转到登录页。</div>
            </div>
        </div>

        <!-- 非遗文化介绍 -->
        <div class="mt-4">
            <div class="jj-section"><h2><em></em>非遗文化介绍</h2></div>
            <div class="jj-desc">${empty product.productDesc ? '暂无介绍' : product.productDesc}</div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
