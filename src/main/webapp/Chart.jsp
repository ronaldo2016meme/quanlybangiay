<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<div class="card-box">
    <h3>Biểu Đồ Doanh Thu Theo Ngày</h3>
    <div class="chart-wrap">
        <canvas id="revenueChart"></canvas>
    </div>
</div>

<script>
    (function () {
        if (typeof Chart === 'undefined') {
            var script = document.createElement('script');
            script.src = 'https://cdn.jsdelivr.net/npm/chart.js';
            script.onload = renderRevenueChart;
            document.head.appendChild(script);
        } else {
            renderRevenueChart();
        }

        function renderRevenueChart() {
            var labels = [
                <c:forEach items="${doanhThuTheoNgay}" var="entry" varStatus="st">
                "${entry.key}"<c:if test="${!st.last}">,</c:if>
                </c:forEach>
            ];
            var values = [
                <c:forEach items="${doanhThuTheoNgay}" var="entry" varStatus="st">
                ${entry.value}<c:if test="${!st.last}">,</c:if>
                </c:forEach>
            ];

            var ctx = document.getElementById('revenueChart');
            if (!ctx) return;

            new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'Doanh thu thực thu (đ)',
                        data: values,
                        backgroundColor: '#2563eb',
                        borderRadius: 6
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true
                        }
                    }
                }
            });
        }
    })();
</script>