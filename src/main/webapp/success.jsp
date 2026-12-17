<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Settlement Confirmed | Apex Payment Gateway</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome 6 -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <!-- Custom FinTech CSS -->
    <link href="css/style.css" rel="stylesheet">
    <style>
        .receipt-card {
            max-width: 650px;
            margin: 0 auto;
            border-radius: 20px;
            background: #ffffff;
            box-shadow: 0 20px 40px -15px rgba(0, 0, 0, 0.15);
            border-top: 8px solid #059669;
        }
        .success-badge-circle {
            width: 76px;
            height: 76px;
            border-radius: 50%;
            background-color: #ecfdf5;
            color: #059669;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 2.2rem;
            box-shadow: 0 0 0 8px rgba(16, 185, 129, 0.15);
        }
    </style>
</head>
<body class="bg-light">

    <!-- Shared Navigation -->
    <jsp:include page="navbar.jsp" />

    <div class="container py-5">
        
        <div class="receipt-card p-4 p-md-5 text-center">
            
            <div class="success-badge-circle mb-3">
                <i class="fa-solid fa-check"></i>
            </div>

            <h3 class="fw-extrabold text-dark mb-1">Payment Successfully Executed</h3>
            <p class="text-muted small mb-4">Funds have been cleared and credited to the beneficiary institution.</p>

            <div class="p-3 rounded-3 bg-light border mb-4 text-start">
                <div class="d-flex justify-content-between align-items-center mb-2 pb-2 border-bottom">
                    <span class="text-muted fs-8 fw-bold text-uppercase">Payment Amount</span>
                    <span class="fs-4 fw-extrabold text-success">
                        $<fmt:formatNumber value="${createdTransaction.amount}" pattern="#,##0.00" /> <span class="fs-8 text-muted">${createdTransaction.currency}</span>
                    </span>
                </div>
                
                <div class="row g-2 small">
                    <div class="col-6 text-muted">Transaction ID:</div>
                    <div class="col-6 text-end fw-bold font-monospace text-primary">
                        <s:property value="createdTransaction.transactionId" />
                    </div>

                    <div class="col-6 text-muted">Beneficiary Merchant:</div>
                    <div class="col-6 text-end fw-semibold text-dark">
                        <s:property value="createdTransaction.recipientName" />
                    </div>

                    <div class="col-6 text-muted">Beneficiary Account:</div>
                    <div class="col-6 text-end text-dark">
                        <s:property value="createdTransaction.recipientAccount" />
                    </div>

                    <div class="col-6 text-muted">Memo / Description:</div>
                    <div class="col-6 text-end text-dark">
                        <s:property value="createdTransaction.description" />
                    </div>

                    <div class="col-6 text-muted">Source Instrument:</div>
                    <div class="col-6 text-end font-monospace text-secondary">
                        <s:property value="createdTransaction.maskedCardNumber" />
                    </div>

                    <div class="col-6 text-muted">Clearing Timestamp:</div>
                    <div class="col-6 text-end text-dark">
                        <s:property value="createdTransaction.timestamp" />
                    </div>

                    <div class="col-6 text-muted">Settlement Status:</div>
                    <div class="col-6 text-end">
                        <span class="badge rounded-pill bg-success px-2 py-1 fs-9 fw-semibold">
                            <i class="fa-solid fa-circle-check me-1"></i> CLEARED / SUCCESS
                        </span>
                    </div>
                </div>
            </div>

            <div class="d-flex flex-wrap gap-2 justify-content-center">
                <button onclick="window.print()" class="btn btn-outline-secondary rounded-pill px-3 py-2 fs-8 fw-semibold">
                    <i class="fa-solid fa-print me-1"></i> Print Receipt
                </button>
                <a href="paymentForm.action" class="btn btn-primary rounded-pill px-4 py-2 fs-8 fw-semibold shadow-sm">
                    <i class="fa-solid fa-plus-circle me-1"></i> Make Another Payment
                </a>
                <a href="dashboard.action" class="btn btn-dark rounded-pill px-3 py-2 fs-8 fw-semibold">
                    <i class="fa-solid fa-chart-pie me-1"></i> Return to Dashboard
                </a>
            </div>

        </div>

    </div>

    <!-- Bootstrap Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
