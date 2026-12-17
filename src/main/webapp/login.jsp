<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Apex Payment Gateway</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome 6 -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <!-- Custom FinTech CSS -->
    <link href="css/style.css" rel="stylesheet">
    <style>
        .login-hero-bg {
            background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 50%, #0c4a6e 100%);
            min-height: 100vh;
        }
        .glass-panel {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(12px);
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.35);
        }
    </style>
</head>
<body class="login-hero-bg d-flex align-items-center py-5">

    <div class="container">
        <div class="row justify-content-center align-items-center">
            
            <!-- Left Info Column -->
            <div class="col-lg-6 text-white mb-5 mb-lg-0 pe-lg-5">
                <div class="d-inline-flex align-items-center gap-2 px-3 py-1 rounded-pill bg-white bg-opacity-10 border border-light border-opacity-25 mb-4">
                    <span class="badge bg-warning text-dark"><i class="fa-solid fa-shield-halved"></i> PCI-DSS</span>
                    <span class="small">Next-Gen Multi-Cloud Transaction Engine</span>
                </div>
                
                <h1 class="display-4 fw-extrabold mb-3">
                    Apex<span class="text-info">Gateway</span> Monolith
                </h1>
                <p class="lead text-light text-opacity-75 mb-4">
                    Enterprise payment orchestration, high-throughput settlement, and multi-tenant financial reporting built on legacy Java 8 &amp; Struts 2 architecture.
                </p>

                <div class="row g-3 text-start">
                    <div class="col-sm-6">
                        <div class="p-3 rounded-3 bg-white bg-opacity-10 border border-white border-opacity-10">
                            <i class="fa-solid fa-bolt text-warning fs-4 mb-2"></i>
                            <h6 class="fw-bold mb-1">Instant Clearance</h6>
                            <p class="small text-white-50 mb-0">Sub-second transaction routing with atomic ledger locks.</p>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="p-3 rounded-3 bg-white bg-opacity-10 border border-white border-opacity-10">
                            <i class="fa-solid fa-cubes text-info fs-4 mb-2"></i>
                            <h6 class="fw-bold mb-1">Modernization Target</h6>
                            <p class="small text-white-50 mb-0">Ready for decomposition into microservices and Cloud Run / EKS.</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Login Form Card -->
            <div class="col-lg-5 col-md-8">
                <div class="glass-panel p-4 p-md-5">
                    
                    <div class="text-center mb-4">
                        <div class="brand-icon mx-auto mb-3 bg-primary text-white shadow">
                            <i class="fa-solid fa-lock fs-5"></i>
                        </div>
                        <h3 class="fw-bold text-dark">Portal Authentication</h3>
                        <p class="text-muted small">Access your merchant settlement console</p>
                    </div>

                    <!-- Struts Error / Alert Handling -->
                    <s:if test="hasActionErrors()">
                        <div class="alert alert-danger d-flex align-items-center py-2 px-3 small rounded-3 mb-4" role="alert">
                            <i class="fa-solid fa-triangle-exclamation me-2 fs-6"></i>
                            <div>
                                <s:actionerror />
                            </div>
                        </div>
                    </s:if>

                    <form action="login.action" method="POST" id="loginForm">
                        <div class="mb-3">
                            <label class="form-label small fw-semibold text-secondary">Username or Account ID</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light text-muted border-end-0"><i class="fa-solid fa-user"></i></span>
                                <input type="text" name="username" id="usernameInput" class="form-control border-start-0" 
                                       placeholder="e.g. demo" required value="<s:property value='username'/>">
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label small fw-semibold text-secondary">Secure Passcode</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light text-muted border-end-0"><i class="fa-solid fa-key"></i></span>
                                <input type="password" name="password" id="passwordInput" class="form-control border-start-0" 
                                       placeholder="••••••••" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary w-100 py-2 fw-bold shadow-sm d-flex align-items-center justify-content-center gap-2">
                            <span>Sign In to Gateway</span>
                            <i class="fa-solid fa-arrow-right"></i>
                        </button>
                    </form>

                    <!-- Quick Demo Credentials Picker -->
                    <div class="mt-4 pt-3 border-top text-center">
                        <p class="text-muted fs-8 fw-semibold text-uppercase mb-2">⚡ Quick Fill Demo Accounts</p>
                        <div class="d-flex flex-wrap gap-2 justify-content-center">
                            <button type="button" class="btn btn-sm btn-outline-secondary rounded-pill px-2 py-1 fs-8" 
                                    onclick="fillCreds('demo', 'demo123')">
                                <i class="fa-solid fa-user-check me-1 text-primary"></i> demo / demo123
                            </button>
                            <button type="button" class="btn btn-sm btn-outline-secondary rounded-pill px-2 py-1 fs-8" 
                                    onclick="fillCreds('admin', 'admin123')">
                                <i class="fa-solid fa-user-gear me-1 text-success"></i> admin / admin123
                            </button>
                            <button type="button" class="btn btn-sm btn-outline-secondary rounded-pill px-2 py-1 fs-8" 
                                    onclick="fillCreds('babu', 'password')">
                                <i class="fa-solid fa-user-tie me-1 text-info"></i> babu / password
                            </button>
                        </div>
                    </div>

                </div>
            </div>

        </div>
    </div>

    <!-- Bootstrap Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function fillCreds(u, p) {
            document.getElementById('usernameInput').value = u;
            document.getElementById('passwordInput').value = p;
        }
    </script>
</body>
</html>
