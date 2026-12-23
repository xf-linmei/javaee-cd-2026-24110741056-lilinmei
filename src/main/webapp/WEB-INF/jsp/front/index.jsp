<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>匠集 · 非遗文创电商</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>

<%@ include file="/WEB-INF/jsp/common/header.jsp" %>

<div class="container">
    <%@ include file="/WEB-INF/jsp/common/msg.jsp" %>

    <!-- ==================== 轮播 Banner（后台可管理）==================== -->
    <s:if test="bannerList != null && bannerList.size() > 0">
        <div id="jjCarousel" class="carousel slide mt-3" data-bs-ride="carousel">
            <div class="carousel-indicators">
                <s:iterator value="bannerList" status="st">
                    <button type="button" data-bs-target="#jjCarousel"
                            data-bs-slide-to="<s:property value='#st.index'/>"
                            class="<s:if test='#st.index == 0'>active</s:if>"></button>
                </s:iterator>
            </div>
            <div class="carousel-inner">
                <s:iterator value="bannerList" status="st">
                    <div class="carousel-item <s:if test='#st.index == 0'>active</s:if>">
                        <a href="${ctx}<s:property value='linkUrl'/>">
                            <img src="${ctx}<s:property value='imageUrl'/>" class="d-block w-100"
                                 style="height:320px;object-fit:cover;" alt="轮播">
                        </a>
                    </div>
                </s:iterator>
            </div>
            <button class="carousel-control-prev" type="button" data-bs-target="#jjCarousel" data-bs-slide="prev">
                <span class="carousel-control-prev-icon"></span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#jjCarousel" data-bs-slide="next">
                <span class="carousel-control-next-icon"></span>
            </button>
        </div>
    </s:if>

    <!-- ==================== 非遗分类导航 ==================== -->
    <div class="jj-section">
        <h2><em></em>非遗分类</h2>
    </div>
    <div class="row">
        <c:forEach items="${categoryList}" var="c">
            <div class="col-6 col-md-3">
                <a class="jj-card text-center" href="${ctx}/product_list.action?categoryId=${c.categoryId}">
                    <div class="jj-card-body">
                        <div style="font-size:20px;letter-spacing:4px;color:#8c2f26;">${c.categoryName}</div>
                        <div class="jj-muted mt-2">${c.categoryDesc}</div>
                    </div>
                </a>
            </div>
        </c:forEach>
    </div>

    <!-- ==================== 热门文创 ==================== -->
    <div class="jj-section">
        <h2><em></em>热门文创</h2>
        <a class="more" href="${ctx}/product_list.action?sort=hot">查看全部 &raquo;</a>
    </div>
    <div class="row">
        <c:forEach items="${hotList}" var="p">
            <%@ include file="/WEB-INF/jsp/common/product_card.jsp" %>
        </c:forEach>
    </div>

    <!-- ==================== 新品推荐 ==================== -->
    <div class="jj-section">
        <h2><em></em>新品推荐</h2>
        <a class="more" href="${ctx}/product_list.action?sort=new">查看全部 &raquo;</a>
    </div>
    <div class="row">
        <c:forEach items="${newList}" var="p">
            <%@ include file="/WEB-INF/jsp/common/product_card.jsp" %>
        </c:forEach>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
