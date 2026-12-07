<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<style>
    .ah9-chart-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 8px;
        flex-wrap: wrap;
        margin-bottom: 8px;
    }
    .ah9-chart-title {
        margin: 0;
        font-size: 14.5px;
        color: #115E59;
    }
    .ah9-chart-actions {
        display: flex;
        gap: 6px;
        flex-wrap: wrap;
        align-items: center;
    }
    .ah9-chart-btn {
        padding: 5px 10px;
        border-radius: 7px;
        border: 1px solid #b8d4cf;
        background-color: #e6f2ef;
        color: #115E59;
        font-size: 12px;
        font-weight: 700;
        cursor: pointer;
    }
    .ah9-chart-btn.active,
    .ah9-chart-btn:hover {
        background-color: #0F766E;
        color: #ffffff;
        border-color: #0F766E;
    }
    .ah9-chart-type-btn {
        padding: 5px 11px;
        border-radius: 7px;
        border: none;
        background-color: #115E59;
        color: #ffffff;
        font-size: 12px;
        font-weight: 700;
        cursor: pointer;
    }
    .ah9-chart-type-btn:hover {
        background-color: #0F766E;
    }
    .ah9-chart-box {
        position: relative;
        width: 100%;
        height: 205px;
        min-height: 205px;
        max-height: 205px;
        overflow: hidden;
    }
    .ah9-chart-box canvas {
        display: block;
        width: 100% !important;
        height: 205px !important;
    }
</style>

<div class="card-box">
    <div class="ah9-chart-header">
        <h3 class="ah9-chart-title" id="ah9ChartHeading">Doanh Thu Theo Ngày</h3>
        <div class="ah9-chart-actions">
            <button type="button" class="ah9-chart-btn active" data-ah9-mode="NGAY" onclick="ah9SelectTimeLevel('NGAY', this)">Ngày</button>
            <button type="button" class="ah9-chart-btn" data-ah9-mode="TUAN" onclick="ah9SelectTimeLevel('TUAN', this)">Tuần</button>
            <button type="button" class="ah9-chart-btn" data-ah9-mode="QUY" onclick="ah9SelectTimeLevel('QUY', this)">Quý</button>
            <button type="button" class="ah9-chart-btn" data-ah9-mode="THANG" onclick="ah9SelectTimeLevel('THANG', this)">Tháng</button>
            <button type="button" class="ah9-chart-btn" data-ah9-mode="NAM" onclick="ah9SelectTimeLevel('NAM', this)">Năm</button>
            <button type="button" class="ah9-chart-type-btn" id="ah9ChartTypeBtn" onclick="ah9ToggleChartType()">Đổi: Đường</button>
        </div>
    </div>
    <div class="ah9-chart-box">
        <canvas id="revenueChart"></canvas>
    </div>
</div>

<script>
    (function () {
        const AH9_TITLES = {
            NGAY: "Doanh Thu Theo Ngày",
            TUAN: "Doanh Thu Theo Tuần",
            QUY: "Doanh Thu Theo Quý",
            THANG: "Doanh Thu Theo Tháng",
            NAM: "Doanh Thu Theo Năm"
        };

        const AH9_SERIES = {
            NGAY: {
                labels: [
                    <c:forEach items="${doanhThuTheoNgay}" var="entry" varStatus="st">
                    "${fn:escapeXml(entry.key)}"<c:if test="${!st.last}">,</c:if>
                    </c:forEach>
                ],
                values: [
                    <c:forEach items="${doanhThuTheoNgay}" var="entry" varStatus="st">
                    ${entry.value}<c:if test="${!st.last}">,</c:if>
                    </c:forEach>
                ]
            },
            TUAN: {
                labels: [
                    <c:forEach items="${listTheoTuan}" var="item" varStatus="st">
                    "${fn:escapeXml(item.ky)}"<c:if test="${!st.last}">,</c:if>
                    </c:forEach>
                ],
                values: [
                    <c:forEach items="${listTheoTuan}" var="item" varStatus="st">
                    ${item.doanhThu}<c:if test="${!st.last}">,</c:if>
                    </c:forEach>
                ]
            },
            QUY: {
                labels: [
                    <c:forEach items="${listTheoQuy}" var="item" varStatus="st">
                    "${fn:escapeXml(item.ky)}"<c:if test="${!st.last}">,</c:if>
                    </c:forEach>
                ],
                values: [
                    <c:forEach items="${listTheoQuy}" var="item" varStatus="st">
                    ${item.doanhThu}<c:if test="${!st.last}">,</c:if>
                    </c:forEach>
                ]
            },
            THANG: {
                labels: [
                    <c:forEach items="${listTheoThang}" var="item" varStatus="st">
                    "${fn:escapeXml(item.ky)}"<c:if test="${!st.last}">,</c:if>
                    </c:forEach>
                ],
                values: [
                    <c:forEach items="${listTheoThang}" var="item" varStatus="st">
                    ${item.doanhThu}<c:if test="${!st.last}">,</c:if>
                    </c:forEach>
                ]
            },
            NAM: {
                labels: [
                    <c:forEach items="${listTheoNam}" var="item" varStatus="st">
                    "${fn:escapeXml(item.ky)}"<c:if test="${!st.last}">,</c:if>
                    </c:forEach>
                ],
                values: [
                    <c:forEach items="${listTheoNam}" var="item" varStatus="st">
                    ${item.doanhThu}<c:if test="${!st.last}">,</c:if>
                    </c:forEach>
                ]
            }
        };

        let ah9ChartInstance = null;
        let ah9Mode = "NGAY";
        let ah9Type = "bar";

        function ah9RenderChart() {
            const canvas = document.getElementById("revenueChart");
            if (!canvas || typeof Chart === "undefined") return;

            const heading = document.getElementById("ah9ChartHeading");
            if (heading) {
                heading.textContent = AH9_TITLES[ah9Mode] || AH9_TITLES.NGAY;
            }

            const serie = AH9_SERIES[ah9Mode] || AH9_SERIES.NGAY;
            const isLine = ah9Type === "line";

            if (ah9ChartInstance) {
                ah9ChartInstance.destroy();
            }

            ah9ChartInstance = new Chart(canvas.getContext("2d"), {
                type: isLine ? "line" : "bar",
                data: {
                    labels: serie.labels,
                    datasets: [{
                        data: serie.values,
                        backgroundColor: isLine ? "rgba(15, 118, 110, 0.14)" : "#0F766E",
                        borderColor: "#115E59",
                        borderWidth: 2,
                        borderRadius: isLine ? 0 : 5,
                        fill: isLine,
                        tension: 0.3,
                        pointRadius: isLine ? 3 : 0
                    }]
                },
                options: {
                    animation: false,
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { display: false },
                        tooltip: {
                            callbacks: {
                                label: function (ctx) {
                                    const val = Number(ctx.parsed.y || 0);
                                    return val.toLocaleString("vi-VN") + " đ";
                                }
                            }
                        }
                    },
                    scales: {
                        x: {
                            ticks: { maxRotation: 0, autoSkip: true, maxTicksLimit: 10, font: { size: 11 } },
                            grid: { display: false }
                        },
                        y: {
                            beginAtZero: true,
                            ticks: {
                                maxTicksLimit: 5,
                                font: { size: 11 },
                                callback: function (value) {
                                    if (Math.abs(value) >= 1000000) {
                                        return (value / 1000000).toFixed(1).replace(/\.0$/, "") + "M";
                                    }
                                    if (Math.abs(value) >= 1000) {
                                        return Math.round(value / 1000) + "k";
                                    }
                                    return value;
                                }
                            }
                        }
                    }
                }
            });

            if (ah9ChartInstance._resizeObserver) {
                try { ah9ChartInstance._resizeObserver.disconnect(); } catch (e) {}
            }
        }

        window.ah9SelectTimeLevel = function (mode, btn) {
            ah9Mode = mode || "NGAY";
            document.querySelectorAll("[data-ah9-mode]").forEach(b => {
                b.classList.toggle("active", b.getAttribute("data-ah9-mode") === ah9Mode);
            });
            if (btn) btn.classList.add("active");
            ah9RenderChart();

            if (typeof window.syncKyFromChart === "function") {
                window.syncKyFromChart(ah9Mode);
            }
        };

        window.ah9ApplyModeExternal = function (mode) {
            ah9Mode = mode || "NGAY";
            document.querySelectorAll("[data-ah9-mode]").forEach(b => {
                b.classList.toggle("active", b.getAttribute("data-ah9-mode") === ah9Mode);
            });
            ah9RenderChart();
        };

        window.ah9ToggleChartType = function () {
            ah9Type = ah9Type === "bar" ? "line" : "bar";
            const btn = document.getElementById("ah9ChartTypeBtn");
            if (btn) {
                btn.textContent = ah9Type === "bar" ? "Đổi: Đường" : "Đổi: Cột";
            }
            ah9RenderChart();
        };

        function ah9Init() {
            if (typeof Chart === "undefined") {
                const s = document.createElement("script");
                s.src = "https://cdn.jsdelivr.net/npm/chart.js";
                s.onload = ah9RenderChart;
                document.head.appendChild(s);
            } else {
                ah9RenderChart();
            }
        }

        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", ah9Init);
        } else {
            ah9Init();
        }
    })();
</script>