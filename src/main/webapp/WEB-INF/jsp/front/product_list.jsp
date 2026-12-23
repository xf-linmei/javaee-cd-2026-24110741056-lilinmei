<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>文创商品 · 匠集</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>

<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <!-- ==================== 筛选栏 ==================== -->
    <div class="jj-filter mt-3">
        <div class="row align-items-center">
            <div class="col-md-6">
                <span class="jj-muted me-2">分类：</span>
                <%-- param.categoryId 为空表示"全部" --%>
                <a class="${empty param.categoryId ? 'active' : ''}" href="${ctx}/product_list.action">全部</a>
                <c:forEach items="${categoryList}" var="c">
                    <a class="${param.categoryId == c.categoryId ? 'active' : ''}"
                       href="${ctx}/product_list.action?categoryId=${c.categoryId}">${c.categoryName}</a>
                </c:forEach>
            </div>
            <div class="col-md-6 text-md-end mt-2 mt-md-0">
                <span class="jj-muted me-2">排序：</span>
                <a class="${empty param.sort || param.sort eq 'default' ? 'active' : ''}"
                   href="${ctx}/product_list.action?categoryId=${param.categoryId}&keyword=${param.keyword}&sort=default">默认</a>
                <a class="${param.sort eq 'hot' ? 'active' : ''}"
                   href="${ctx}/product_list.action?categoryId=${param.categoryId}&keyword=${param.keyword}&sort=hot">销量</a>
                <a class="${param.sort eq 'new' ? 'active' : ''}"
                   href="${ctx}/product_list.action?categoryId=${param.categoryId}&keyword=${param.keyword}&sort=new">最新</a>
                <a class="${param.sort eq 'price_asc' ? 'active' : ''}"
                   href="${ctx}/product_list.action?categoryId=${param.categoryId}&keyword=${param.keyword}&sort=price_asc">价格↑</a>
                <a class="${param.sort eq 'price_desc' ? 'active' : ''}"
                   href="${ctx}/product_list.action?categoryId=${param.categoryId}&keyword=${param.keyword}&sort=price_desc">价格↓</a>
            </div>
        </div>
        <!-- 价格区间筛选表单 -->
        <form class="row g-2 mt-2" action="${ctx}/product_list.action" method="get">
            <input type="hidden" name="categoryId" value="${param.categoryId}">
            <input type="hidden" name="keyword" value="${param.keyword}">
            <input type="hidden" name="sort" value="${param.sort}">
            <div class="col-auto">
                <input type="text" class="form-control form-control-sm" name="minPrice"
                       placeholder="最低价" value="${param.minPrice}" style="width:110px;">
            </div>
            <div class="col-auto">—</div>
            <div class="col-auto">
                <input type="text" class="form-control form-control-sm" name="maxPrice"
                       placeholder="最高价" value="${param.maxPrice}" style="width:110px;">
            </div>
            <div class="col-auto">
                <button type="submit" class="jj-btn jj-btn-sm">筛选</button>
            </div>
        </form>
    </div>

    <!-- ==================== 商品列表 ==================== -->
    <div class="row">
        <c:forEach items="${page.list}" var="p">
            <%@ include file="/WEB-INF/jsp/common/product_card.jsp" %>
        </c:forEach>
        <c:if test="${empty page.list}">
            <div class="text-center py-5 jj-muted">没有找到符合条件的文创商品，换个关键词试试~</div>
        </c:if>
    </div>

    <!-- ==================== 分页（Page 对象属性）==================== -->
    <c:if test="${page.totalPage > 1}">
        <div class="jj-page text-center mt-4">
            <%-- 上一页 --%>
            <c:if test="${page.hasPrev}">
                <c:url var="prevUrl" value="/product_list.action">
                    <c:param name="pageNo" value="${page.prev}"/>
                    <c:param name="categoryId" value="${param.categoryId}"/>
                    <c:param name="keyword" value="${param.keyword}"/>
                    <c:param name="minPrice" value="${param.minPrice}"/>
                    <c:param name="maxPrice" value="${param.maxPrice}"/>
                    <c:param name="sort" value="${param.sort}"/>
                </c:url>
                <a href="${prevUrl}">上一页</a>
            </c:if>
            <%-- 页码 --%>
            <c:forEach begin="1" end="${page.totalPage}" var="i">
                <c:url var="iUrl" value="/product_list.action">
                    <c:param name="pageNo" value="${i}"/>
                    <c:param name="categoryId" value="${param.categoryId}"/>
                    <c:param name="keyword" value="${param.keyword}"/>
                    <c:param name="minPrice" value="${param.minPrice}"/>
                    <c:param name="maxPrice" value="${param.maxPrice}"/>
                    <c:param name="sort" value="${param.sort}"/>
                </c:url>
                <c:choose>
                    <c:when test="${i == page.pageNo}">
                        <span class="current">${i}</span>
                    </c:when>
                    <c:otherwise>
                        <a href="${iUrl}">${i}</a>
                    </c:otherwise>
                </c:choose>
            </c:forEach>
            <%-- 下一页 --%>
            <c:if test="${page.hasNext}">
                <c:url var="nextUrl" value="/product_list.action">
                    <c:param name="pageNo" value="${page.next}"/>
                    <c:param name="categoryId" value="${param.categoryId}"/>
                    <c:param name="keyword" value="${param.keyword}"/>
                    <c:param name="minPrice" value="${param.minPrice}"/>
                    <c:param name="maxPrice" value="${param.maxPrice}"/>
                    <c:param name="sort" value="${param.sort}"/>
                </c:url>
                <a href="${nextUrl}">下一页</a>
            </c:if>
            <span class="jj-muted ms-2">共 ${page.totalCount} 件 / ${page.totalPage} 页</span>
        </div>
    </c:if>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
</body>
</html>
