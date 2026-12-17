<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Process Payment | Apex Payment Gateway</title>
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

        <!-- Breadcrumb & Title -->
        <div class="mb-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-1 fs-8">
                    <li class="breadcrumb-item"><a href="dashboard.action">Dashboard</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Disburse Payment</li>
                </ol>
            </nav>
            <h3 class="fw-bold text-dark mb-1">Single Remittance &amp; Settlement</h3>
            <p class="text-muted small mb-0">Authorize payment routing through the Apex monolithic gateway engine</p>
        </div>

        <div class="row g-4">
            
            <!-- Left Column: Live Card Preview & Security Info -->
            <div class="col-lg-5">
                
                <!-- Live Interactive Credit Card Component -->
                <div class="credit-card-preview mb-4">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <span class="fs-7 fw-bold tracking-wider text-uppercase text-white-50">Apex Corporate Card</span>
                        <i class="fa-brands fa-cc-visa fs-1 text-white"></i>
                    </div>

                    <div class="chip-icon mb-4"></div>

                    <div class="card-number-display mb-4" id="previewCardNumber">
                        •••• •••• •••• ••••
                    </div>

                    <div class="d-flex justify-content-between align-items-end">
                        <div>
                            <span class="fs-9 text-uppercase text-white-50 d-block">Authorized Sender</span>
                            <span class="fw-bold fs-7 text-uppercase" id="previewCardHolder">
                                <s:property value="user.fullName" />
                            </span>
                        </div>
                        <div class="text-end">
                            <span class="fs-9 text-uppercase text-white-50 d-block">Expires</span>
                            <span class="fw-bold fs-7 font-monospace" id="previewExpiry">MM/YY</span>
                        </div>
                    </div>
                </div>

                <!-- Account Balance Widget -->
                <div class="card border-0 shadow-sm p-3 mb-3 bg-white">
                    <div class="d-flex align-items-center justify-content-between">
                        <div>
                            <span class="text-muted fs-8 fw-bold text-uppercase d-block">Available Funds</span>
                            <span class="fs-4 fw-extrabold text-success">
                                $<fmt:formatNumber value="${user.balance}" pattern="#,##0.00" />
                            </span>
                        </div>
                        <div class="badge bg-success bg-opacity-10 text-success p-2 rounded-3 fs-6">
                            <i class="fa-solid fa-circle-check"></i>
                        </div>
                    </div>
                </div>

                <!-- Security Assurance Card -->
                <div class="p-3 rounded-3 bg-light border border-secondary border-opacity-10">
                    <div class="d-flex align-items-center gap-2 mb-2 text-dark fw-bold fs-7">
                        <i class="fa-solid fa-lock text-primary"></i> Zero-Knowledge Processing
                    </div>
                    <p class="fs-8 text-muted mb-0">
                        All transaction parameters are scrubbed and encrypted in accordance with ISO/IEC 27001 and PCI-DSS compliance specifications.
                    </p>
                </div>

            </div>

            <!-- Right Column: Payment Authorization Form -->
            <div class="col-lg-7">
                <div class="card border-0 shadow-sm p-4 p-md-4 bg-white">
                    
                    <h5 class="fw-bold text-dark mb-3 border-bottom pb-2">
                        <i class="fa-solid fa-file-invoice-dollar me-2 text-primary"></i> Payment Details
                    </h5>

                    <!-- Struts Validation / Error Messaging -->
                    <s:if test="hasActionErrors()">
                        <div class="alert alert-danger d-flex align-items-center py-2 px-3 small rounded-3 mb-4" role="alert">
                            <i class="fa-solid fa-circle-exclamation me-2 fs-6"></i>
                            <div>
                                <s:actionerror />
                            </div>
                        </div>
                    </s:if>

                    <form action="processPayment.action" method="POST" id="paymentForm">
                        
                        <!-- Recipient Details -->
                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold text-secondary">Beneficiary Entity / Merchant</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light text-muted"><i class="fa-solid fa-building"></i></span>
                                    <input type="text" name="recipientName" class="form-control" 
                                           placeholder="e.g. AWS Cloud Services" required value="<s:property value='recipientName'/>">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold text-secondary">Beneficiary Account / IBAN</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light text-muted"><i class="fa-solid fa-hashtag"></i></span>
                                    <input type="text" name="recipientAccount" class="form-control" 
                                           placeholder="ACC-4891-7721" required value="<s:property value='recipientAccount'/>">
                                </div>
                            </div>
                        </div>

                        <!-- Amount & Memo -->
                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold text-secondary">Remittance Amount ($ USD)</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light fw-bold text-primary">$</span>
                                    <input type="number" step="0.01" min="1.00" name="amount" class="form-control fw-bold" 
                                           placeholder="0.00" required value="<s:property value='amount'/>">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold text-secondary">Purpose / Invoice Memo</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light text-muted"><i class="fa-solid fa-tag"></i></span>
                                    <input type="text" name="description" class="form-control" 
                                           placeholder="e.g. Monthly Kubernetes Hosting Fee" value="<s:property value='description'/>">
                                </div>
                            </div>
                        </div>

                        <h6 class="fw-bold text-dark mt-4 mb-3 border-bottom pb-2">
                            <i class="fa-solid fa-credit-card me-2 text-primary"></i> Source Payment Instrument
                        </h6>

                        <!-- Card Number with dynamic preview sync -->
                        <div class="mb-3">
                            <label class="form-label small fw-semibold text-secondary">Credit / Corporate Debit Card Number</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light text-muted"><i class="fa-solid fa-credit-card"></i></span>
                                <input type="text" name="cardNumber" id="cardNumberInput" class="form-control font-monospace" 
                                       placeholder="4532 8901 2345 6789" maxlength="19" required
                                       oninput="formatAndPreviewCard(this)">
                            </div>
                        </div>

                        <div class="row g-3 mb-4">
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold text-secondary">Expiration Date</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light text-muted"><i class="fa-regular fa-calendar"></i></span>
                                    <input type="text" name="cardExpiry" id="cardExpiryInput" class="form-control font-monospace" 
                                           placeholder="MM/YY" maxlength="5" required
                                           oninput="previewExpiryUpdate(this)">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold text-secondary">Security Code (CVV)</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light text-muted"><i class="fa-solid fa-shield"></i></span>
                                    <input type="password" name="cardCvv" class="form-control font-monospace" 
                                           placeholder="•••" maxlength="4" required>
                                </div>
                            </div>
                        </div>

                        <!-- Submit CTA Button -->
                        <div class="d-flex gap-3 align-items-center">
                            <button type="submit" class="btn btn-primary px-4 py-2 fw-bold shadow-sm d-flex align-items-center gap-2">
                                <i class="fa-solid fa-paper-plane"></i>
                                <span>Authorize &amp; Transfer Funds</span>
                            </button>
                            <a href="dashboard.action" class="btn btn-outline-secondary px-3 py-2">
                                Cancel
                            </a>
                        </div>

                    </form>

                </div>
            </div>

        </div>

    </div>

    <!-- Bootstrap Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Dynamic Card Preview Script -->
    <script>
        function formatAndPreviewCard(input) {
            let val = input.value.replace(/\D/g, '');
            let formatted = '';
            for (let i = 0; i < val.length; i++) {
                if (i > 0 && i % 4 === 0) formatted += ' ';
                formatted += val[i];
            }
            input.value = formatted;
            
            let preview = document.getElementById('previewCardNumber');
            if (formatted.length > 0) {
                preview.textContent = formatted;
            } else {
                preview.textContent = '•••• •••• •••• ••••';
            }
        }

        function previewExpiryUpdate(input) {
            let val = input.value.replace(/\D/g, '');
            if (val.length >= 2) {
                input.value = val.substring(0, 2) + '/' + val.substring(2, 4);
            } else {
                input.value = val;
            }
            let preview = document.getElementById('previewExpiry');
            preview.textContent = input.value || 'MM/YY';
        }
    </script>
</body>
</html>
