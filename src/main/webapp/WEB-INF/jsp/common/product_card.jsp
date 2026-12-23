<%--
  商品卡片片段（静态包含版）
  用法：在 c:forEach 中把当前商品放进 page 作用域变量 p，然后 include 本文件
        <c:forEach items="${page.list}" var="p">
            <%@ include file="/WEB-INF/jsp/common/product_card.jsp" %>
        </c:forEach>
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="col-6 col-md-4 col-lg-3">
    <a class="jj-card" href="${ctx}/product_detail.action?productId=${p.productId}">
        <%-- 主图：数据库存的是 /upload/... 这里拼上项目名 --%>
        <img src="${ctx}${p.mainImage}" alt="${p.productName}">
        <div class="jj-card-body">
            <div class="name">${p.productName}
                <%-- 非遗标签：热销 / 新品 / 库存紧张，增强文创辨识度 --%>
                <c:if test="${p.isHot == 1}">
                    <span class="jj-tag hot">热销</span>
                </c:if>
                <c:if test="${p.isNew == 1}">
                    <span class="jj-tag new">新品</span>
                </c:if>
                <c:if test="${p.lowStock}">
                    <span class="jj-tag low">仅剩${p.stock}件</span>
                </c:if>
            </div>
            <div class="desc">${p.categoryName}</div>
            <div class="jj-price">￥${p.price}
                <small class="jj-muted float-end">已售 ${p.sales} 件</small>
            </div>
        </div>
    </a>
</div>
