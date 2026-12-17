<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaction History &amp; Ledger | Apex Payment Gateway</title>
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

        <!-- Top Header & Filter Controls -->
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4 pb-3 border-bottom">
            <div>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-1 fs-8">
                        <li class="breadcrumb-item"><a href="dashboard.action">Dashboard</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Audit Ledger</li>
                    </ol>
                </nav>
                <h3 class="fw-bold text-dark mb-0">Disbursal &amp; Remittance Ledger</h3>
            </div>
            
            <div class="mt-3 mt-md-0 d-flex gap-2">
                <a href="paymentForm.action" class="btn btn-primary rounded-pill px-3 py-2 fs-8 fw-semibold shadow-sm d-flex align-items-center gap-2">
                    <i class="fa-solid fa-plus-circle"></i>
                    <span>New Disbursal</span>
                </a>
                <button onclick="exportCSV()" class="btn btn-outline-secondary rounded-pill px-3 py-2 fs-8 fw-semibold d-flex align-items-center gap-2">
                    <i class="fa-solid fa-file-csv text-success"></i>
                    <span>Export CSV</span>
                </button>
            </div>
        </div>

        <!-- Search Bar and Filter Controls -->
        <div class="card border-0 shadow-sm p-3 mb-4 bg-white">
            <form action="history.action" method="GET" class="row g-2 align-items-center">
                <div class="col-md-9 col-sm-8">
                    <div class="input-group">
                        <span class="input-group-text bg-light text-muted border-end-0">
                            <i class="fa-solid fa-magnifying-glass"></i>
                        </span>
                        <input type="text" name="query" class="form-control border-start-0" 
                               placeholder="Filter by Transaction ID, Merchant Name, or Memo..." 
                               value="<s:property value='query'/>">
                    </div>
                </div>
                <div class="col-md-3 col-sm-4 d-flex gap-2">
                    <button type="submit" class="btn btn-dark w-100 fw-semibold fs-8 rounded-pill">
                        Filter Records
                    </button>
                    <s:if test="query != null && query.length() > 0">
                        <a href="history.action" class="btn btn-outline-secondary fs-8 rounded-pill px-3" title="Clear Filter">
                            <i class="fa-solid fa-xmark"></i>
                        </a>
                    </s:if>
                </div>
            </form>
        </div>

        <!-- Ledger Data Table -->
        <div class="card shadow-sm border-0 bg-white">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0" id="ledgerTable">
                        <thead>
                            <tr>
                                <th class="ps-4">Transaction ID</th>
                                <th>Recipient Entity / Account</th>
                                <th>Memo / Business Purpose</th>
                                <th>Payment Method</th>
                                <th>Clearing Date</th>
                                <th>Remitted Amount</th>
                                <th class="text-center pe-4">Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <s:if test="transactions.size() > 0">
                                <s:iterator value="transactions">
                                    <tr>
                                        <td class="ps-4 fw-bold font-monospace text-primary">
                                            <i class="fa-solid fa-receipt me-1 text-muted fs-8"></i>
                                            <s:property value="transactionId" />
                                        </td>
                                        <td>
                                            <div class="fw-semibold text-dark"><s:property value="recipientName" /></div>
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
                                </s:iterator>
                            </s:if>
                            <s:else>
                                <tr>
                                    <td colspan="7" class="text-center py-5 text-muted">
                                        <i class="fa-solid fa-magnifying-glass fs-2 mb-2 d-block text-secondary"></i>
                                        No transactions matched your search criteria.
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

    <!-- Client-Side CSV Export Utility for Demo -->
    <script>
        function exportCSV() {
            let table = document.getElementById("ledgerTable");
            let rows = table.querySelectorAll("tr");
            let csv = [];
            for (let i = 0; i < rows.length; i++) {
                let row = [], cols = rows[i].querySelectorAll("td, th");
                for (let j = 0; j < cols.length; j++) {
                    let text = cols[j].innerText.replace(/(\r\n|\n|\r)/gm, " ").trim();
                    text = text.replace(/"/g, '""');
                    row.push('"' + text + '"');
                }
                csv.push(row.join(","));
            }
            let csvFile = new Blob([csv.join("\n")], { type: "text/csv" });
            let downloadLink = document.createElement("a");
            downloadLink.download = "apex_payment_ledger_" + new Date().toISOString().slice(0, 10) + ".csv";
            downloadLink.href = window.URL.createObjectURL(csvFile);
            downloadLink.style.display = "none";
            document.body.appendChild(downloadLink);
            downloadLink.click();
            document.body.removeChild(downloadLink);
        }
    </script>
</body>
</html>
