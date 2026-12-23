package com.heritage.action.admin;

import com.heritage.common.BaseAction;
import com.heritage.common.Constant;
import com.heritage.entity.Orders;
import com.heritage.service.OrderService;
import com.heritage.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Scope;
import org.springframework.stereotype.Controller;

import java.math.BigDecimal;
import java.util.List;

/**
 * 后台经营概览 Action（需求说明书 FR-17）
 *
 * <p>管理员登录后第一屏展示三项关键数据：订单总数、销售额、低库存商品数，
 * 并列出最近 5 笔订单。统计逻辑复用 OrderService / ProductService，
 * 不新增独立数据表，保持分层结构不变。</p>
 */
@Controller("com.heritage.action.admin.IndexAction")
@Scope("prototype")
public class IndexAction extends BaseAction {

    private static final long serialVersionUID = 1L;

    @Autowired
    private OrderService orderService;
    @Autowired
    private ProductService productService;

    // ==================== 页面数据 ====================
    private int orderCount;             // 订单总数
    private BigDecimal salesAmount;     // 销售额（已支付且未取消）
    private int lowStockCount;          // 低库存上架商品数
    private List<Orders> recentOrders;  // 最近 5 笔订单

    public String index() {
        orderCount = orderService.countAllOrders();
        salesAmount = orderService.getSalesAmount();
        lowStockCount = productService.countLowStock();
        recentOrders = orderService.listAdminOrders(null, null, 1, 5).getList();
        return SUCCESS;
    }

    /** 低库存阈值，供 JSP 提示文案使用 */
    public int getLowStockThreshold() {
        return Constant.LOW_STOCK_THRESHOLD;
    }

    public int getOrderCount() {
        return orderCount;
    }

    public BigDecimal getSalesAmount() {
        return salesAmount;
    }

    public int getLowStockCount() {
        return lowStockCount;
    }

    public List<Orders> getRecentOrders() {
        return recentOrders;
    }
}
