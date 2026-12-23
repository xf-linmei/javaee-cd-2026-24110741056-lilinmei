package com.heritage.listener;

import com.heritage.service.OrderService;
import org.springframework.web.context.WebApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;

/**
 * 订单超时自动取消定时任务
 *
 * <p>需求说明书 P2 演进项落地：应用启动后由守护线程每 5 分钟扫描一次，
 * 把下单超过 30 分钟仍未支付的待付款订单自动取消，并回补库存。</p>
 *
 * <p>关键点：
 * ① 从 Spring 容器取 OrderService 代理对象，cancelOrder() 上的声明式事务才会生效；
 * ② 取消动作复用 OrderServiceImpl.cancelOrder()（内部已含回补库存逻辑），不重复实现业务；
 * ③ 守护线程 + contextDestroyed 时 shutdownNow，不阻塞 Tomcat 停止。</p>
 */
public class OrderTimeoutListener implements ServletContextListener {

    /** 超时阈值：下单后 30 分钟未支付 */
    private static final int TIMEOUT_MINUTES = 30;
    /** 单次扫描最多处理 50 笔，避免长事务 */
    private static final int BATCH_LIMIT = 50;

    private ScheduledExecutorService scheduler;

    @Override
    public void contextInitialized(final ServletContextEvent sce) {
        scheduler = Executors.newSingleThreadScheduledExecutor(new ThreadFactory() {
            @Override
            public Thread newThread(Runnable r) {
                Thread t = new Thread(r, "heritage-order-timeout");
                t.setDaemon(true);
                return t;
            }
        });
        scheduler.scheduleAtFixedRate(new Runnable() {
            @Override
            public void run() {
                try {
                    WebApplicationContext ctx =
                            WebApplicationContextUtils.getWebApplicationContext(sce.getServletContext());
                    if (ctx == null) {
                        return;
                    }
                    OrderService orderService = ctx.getBean("orderService", OrderService.class);
                    List<Integer> timeoutIds = orderService.findTimeoutOrders(TIMEOUT_MINUTES, BATCH_LIMIT);
                    int canceled = 0;
                    for (Integer orderId : timeoutIds) {
                        if (orderService.cancelOrder(orderId) > 0) {
                            canceled++;
                        }
                    }
                    if (canceled > 0) {
                        System.out.println("【匠集】定时任务：自动取消超时订单 " + canceled + " 笔，库存已回补");
                    }
                } catch (Exception e) {
                    System.err.println("【匠集】超时订单扫描异常：" + e.getMessage());
                }
            }
        }, 1, 5, TimeUnit.MINUTES);
        System.out.println("【匠集】订单超时自动取消任务已启动");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        if (scheduler != null) {
            scheduler.shutdownNow();
        }
    }
}
