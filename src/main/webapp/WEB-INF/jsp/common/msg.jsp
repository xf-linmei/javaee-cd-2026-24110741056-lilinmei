<%--
  公共提示信息片段
  1) actionError  ：Action 中 addActionError() 添加的错误（转发跳转时有效）
  2) actionMessage：Action 中 addActionMessage() 添加的提示
  3) flashMsg     ：BaseAction.setFlashMsg() 存入 session 的一次性提示（重定向后仍有效，显示即清除）
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>

<s:if test="hasActionErrors()">
    <div class="jj-error">
        <s:iterator value="actionErrors">
            <div><s:property/></div>
        </s:iterator>
    </div>
</s:if>

<s:if test="hasActionMessages()">
    <div class="jj-msg">
        <s:iterator value="actionMessages">
            <div><s:property/></div>
        </s:iterator>
    </div>
</s:if>

<s:if test="#session.flashMsg != null">
    <div class="jj-msg">
        <s:property value="#session.flashMsg"/>
    </div>
    <%-- 显示后立即从 session 中移除，保证只提示一次 --%>
    <% session.removeAttribute("flashMsg"); %>
</s:if>
