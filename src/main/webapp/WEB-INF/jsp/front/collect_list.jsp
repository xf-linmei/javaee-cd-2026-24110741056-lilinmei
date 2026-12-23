<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的收藏 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <div class="jj-section mt-3"><h2><em></em>我的收藏</h2></div>

    <c:choose>
        <c:when test="${empty collectList}">
            <div class="jj-panel text-center py-5">
                <p class="jj-muted">还没有收藏任何文创商品</p>
                <a class="jj-btn" href="${ctx}/product_list.action">去逛逛</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="row">
                <c:forEach items="${collectList}" var="c">
                    <div class="col-6 col-md-4 col-lg-3">
                        <div class="jj-card">
                            <%-- collect 对象中已关联商品信息（Mapper 的 association 查询） --%>
                            <a href="${ctx}/product_detail.action?productId=${c.productId}">
                                <img src="${ctx}${c.product.mainImage}" alt="${c.product.productName}">
                            </a>
                            <div class="jj-card-body">
                                <div class="name">
                                    <a href="${ctx}/product_detail.action?productId=${c.productId}">${c.product.productName}</a>
                                </div>
                                <div class="jj-price">￥${c.product.price}</div>
                                <div class="text-end mt-1">
                                    <a class="jj-muted" href="${ctx}/collect_delete.action?productId=${c.productId}"
                                       onclick="return confirm('确定取消收藏吗？');">取消收藏</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
