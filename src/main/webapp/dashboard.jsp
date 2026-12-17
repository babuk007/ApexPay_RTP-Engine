<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enterprise Dashboard | Apex Payment Gateway</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome 6 -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <!-- Custom FinTech CSS -->
    <link href="css/style.css" rel="stylesheet">
</head>
<body>

    <!-- Shared Navigation -->
    <jsp:include page="navbar.jsp" />

    <div class="container py-4">

        <!-- Top Greeting Bar -->
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4 pb-3 border-bottom">
            <div>
                <h3 class="fw-bold mb-1 text-dark">
                    Welcome back, <s:property value="user.fullName" />
                </h3>
                <p class="text-muted small mb-0">
                    <i class="fa-solid fa-building-columns me-1 text-primary"></i> Account Number: 
                    <span class="fw-semibold text-dark"><s:property value="user.accountNumber" /></span> 
                    &nbsp;•&nbsp; Currency: <span class="badge bg-secondary"><s:property value="user.currency" /></span>
                </p>
            </div>
            <div class="mt-3 mt-md-0 d-flex gap-2">
                <a href="paymentForm.action" class="btn btn-primary shadow-sm rounded-pill px-3 py-2 d-flex align-items-center gap-2">
                    <i class="fa-solid fa-plus-circle"></i>
                    <span>Execute Payment</span>
                </a>
                <a href="history.action" class="btn btn-outline-secondary rounded-pill px-3 py-2 d-flex align-items-center gap-2">
                    <i class="fa-solid fa-clock-rotate-left"></i>
                    <span>Full Ledger</span>
                </a>
            </div>
        </div>

        <!-- 4 Metric Cards Grid -->
        <div class="row g-3 mb-4">
            
            <!-- Balance Card -->
            <div class="col-xl-3 col-sm-6">
                <div class="card h-100 card-hover shadow-sm border-0 bg-white p-3">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <span class="text-muted fs-8 fw-bold text-uppercase tracking-wider">Settlement Balance</span>
                        <div class="rounded-circle bg-success bg-opacity-10 text-success p-2 fs-6">
                            <i class="fa-solid fa-wallet"></i>
                        </div>
                    </div>
                    <h3 class="fw-extrabold text-dark mb-1">
                        $<fmt:formatNumber value="${user.balance}" pattern="#,##0.00" />
                    </h3>
                    <div class="d-flex align-items-center fs-8 text-success fw-semibold">
                        <i class="fa-solid fa-arrow-trend-up me-1"></i> Liquidity Available
                    </div>
                </div>
            </div>

            <!-- Total Volume Card -->
            <div class="col-xl-3 col-sm-6">
                <div class="card h-100 card-hover shadow-sm border-0 bg-white p-3">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <span class="text-muted fs-8 fw-bold text-uppercase tracking-wider">Disbursed Volume</span>
                        <div class="rounded-circle bg-primary bg-opacity-10 text-primary p-2 fs-6">
                            <i class="fa-solid fa-money-bill-transfer"></i>
                        </div>
                    </div>
                    <h3 class="fw-extrabold text-dark mb-1">
                        $<fmt:formatNumber value="${totalVolume}" pattern="#,##0.00" />
                    </h3>
                    <div class="d-flex align-items-center fs-8 text-muted">
                        <i class="fa-solid fa-check-double me-1 text-primary"></i> Cleared Settlements
                    </div>
                </div>
            </div>

            <!-- Total Transactions Card -->
            <div class="col-xl-3 col-sm-6">
                <div class="card h-100 card-hover shadow-sm border-0 bg-white p-3">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <span class="text-muted fs-8 fw-bold text-uppercase tracking-wider">Transactions Processed</span>
                        <div class="rounded-circle bg-info bg-opacity-10 text-info p-2 fs-6">
                            <i class="fa-solid fa-receipt"></i>
                        </div>
                    </div>
                    <h3 class="fw-extrabold text-dark mb-1">
                        <s:property value="totalTransactions" />
                    </h3>
                    <div class="d-flex align-items-center fs-8 text-muted">
                        <i class="fa-solid fa-clock me-1 text-info"></i> Recorded on Ledger
                    </div>
                </div>
            </div>

            <!-- SLA & Compliance Card -->
            <div class="col-xl-3 col-sm-6">
                <div class="card h-100 card-hover shadow-sm border-0 bg-white p-3">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <span class="text-muted fs-8 fw-bold text-uppercase tracking-wider">Gateway Status</span>
                        <div class="rounded-circle bg-warning bg-opacity-10 text-warning p-2 fs-6">
                            <i class="fa-solid fa-shield-halved"></i>
                        </div>
                    </div>
                    <h3 class="fw-extrabold text-success mb-1">
                        99.99% <span class="fs-8 text-muted fw-normal">SLA</span>
                    </h3>
                    <div class="d-flex align-items-center fs-8 text-success fw-semibold">
                        <i class="fa-solid fa-circle-check me-1"></i> Core Nodes Operational
                    </div>
                </div>
            </div>

        </div>

        <!-- Modernization Showcase Callout Banner -->
        <div class="card border-0 shadow-sm mb-4 text-white" style="background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);">
            <div class="card-body p-4 d-flex flex-column flex-md-row align-items-md-center justify-content-between gap-3">
                <div class="d-flex align-items-center gap-3">
                    <div class="p-3 rounded-3 bg-primary bg-opacity-25 text-info fs-3">
                        <i class="fa-solid fa-cloud-arrow-up"></i>
                    </div>
                    <div>
                        <h5 class="fw-bold mb-1 text-white">Modernization Candidate Demonstration</h5>
                        <p class="small text-light text-opacity-75 mb-0">
                            Current stack: <span class="badge bg-danger">Legacy Java 8 / Struts 2 Monolith</span>. 
                            Candidate for containerization via Docker, Cloud Migration to AWS ECS Fargate or GCP Cloud Run, and REST API decoupling.
                        </p>
                    </div>
                </div>
                <div class="text-nowrap">
                    <span class="badge bg-info text-dark px-3 py-2 fw-bold">Ready for Refactoring</span>
                </div>
            </div>
        </div>

        <!-- Recent Transactions Section -->
        <div class="card shadow-sm border-0">
            <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                <h5 class="fw-bold mb-0 text-dark">
                    <i class="fa-solid fa-list-check me-2 text-primary"></i> Recent Disbursals &amp; Settlements
                </h5>
                <a href="history.action" class="btn btn-sm btn-outline-primary rounded-pill px-3">
                    View Complete History <i class="fa-solid fa-chevron-right ms-1 fs-8"></i>
                </a>
            </div>
            
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                            <tr>
                                <th class="ps-4">Reference ID</th>
                                <th>Recipient Entity</th>
                                <th>Memo / Description</th>
                                <th>Disbursed From Card</th>
                                <th>Execution Timestamp</th>
                                <th>Amount</th>
                                <th class="text-center pe-4">Settlement Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <s:if test="recentTransactions.size() > 0">
                                <s:iterator value="recentTransactions" status="stat">
                                    <s:if test="#stat.index < 5">
                                        <tr>
                                            <td class="ps-4 fw-bold font-monospace text-primary">
                                                <i class="fa-solid fa-receipt me-1 text-muted fs-8"></i>
                                                <s:property value="transactionId" />
                                            </td>
                                            <td class="fw-semibold text-dark">
                                                <s:property value="recipientName" />
                                                <div class="text-muted fs-8"><s:property value="recipientAccount" /></div>
                                            </td>
                                            <td class="text-secondary small">
                                                <s:property value="description" />
                                            </td>
                                            <td class="font-monospace small text-muted">
                                                <i class="fa-brands fa-cc-visa me-1 text-primary"></i>
                                                <s:property value="maskedCardNumber" />
                                            </td>
                                            <td class="small text-muted">
                                                <s:property value="timestamp" />
                                            </td>
                                            <td class="fw-bold text-dark">
                                                -$<fmt:formatNumber value="${amount}" pattern="#,##0.00" />
                                                <span class="fs-9 text-muted"><s:property value="currency" /></span>
                                            </td>
                                            <td class="text-center pe-4">
                                                <span class="badge rounded-pill badge-success-soft px-3 py-2 fs-8 fw-semibold">
                                                    <i class="fa-solid fa-circle-check me-1"></i> <s:property value="status" />
                                                </span>
                                            </td>
                                        </tr>
                                    </s:if>
                                </s:iterator>
                            </s:if>
                            <s:else>
                                <tr>
                                    <td colspan="7" class="text-center py-5 text-muted">
                                        <i class="fa-solid fa-box-open fs-2 mb-2 d-block text-secondary"></i>
                                        No recent transactions recorded yet. Click "Execute Payment" to create one.
                                    </td>
                                </tr>
                            </s:else>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>

    <!-- Bootstrap Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
