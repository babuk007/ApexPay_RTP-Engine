<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<nav class="navbar navbar-expand-lg navbar-dark bg-gradient-primary shadow-sm sticky-top">
    <div class="container-fluid px-4">
        <a class="navbar-brand fw-bold d-flex align-items-center" href="dashboard.action">
            <div class="brand-icon me-2">
                <i class="fa-solid fa-bolt-lightning text-warning"></i>
            </div>
            <span class="brand-name">Apex<span class="text-info">Gateway</span></span>
            <span class="badge bg-light text-dark ms-2 fs-8 fw-semibold text-uppercase tracking-wider">Enterprise v1.0</span>
        </a>
        
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent"
                aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarContent">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-3">
                <li class="nav-item">
                    <a class="nav-link px-3 ${pageContext.request.requestURI.endsWith('dashboard.jsp') ? 'active fw-bold' : ''}" 
                       href="dashboard.action">
                        <i class="fa-solid fa-chart-pie me-1"></i> Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link px-3 ${pageContext.request.requestURI.endsWith('payment.jsp') ? 'active fw-bold' : ''}" 
                       href="paymentForm.action">
                        <i class="fa-solid fa-paper-plane me-1"></i> Send Payment
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link px-3 ${pageContext.request.requestURI.endsWith('history.jsp') ? 'active fw-bold' : ''}" 
                       href="history.action">
                        <i class="fa-solid fa-receipt me-1"></i> Transactions
                    </a>
                </li>
            </ul>

            <div class="d-flex align-items-center gap-3">
                <div class="user-profile-pill d-flex align-items-center bg-white bg-opacity-10 px-3 py-1 rounded-pill text-white border border-light border-opacity-25">
                    <div class="avatar-circle me-2 bg-info text-dark fw-bold">
                        <i class="fa-solid fa-user-shield"></i>
                    </div>
                    <div class="d-flex flex-column text-start">
                        <span class="user-name small fw-bold">${sessionScope.currentUser.fullName != null ? sessionScope.currentUser.fullName : sessionScope.username}</span>
                        <span class="user-acc text-white-50 fs-9">${sessionScope.currentUser.accountNumber}</span>
                    </div>
                </div>

                <a href="logout.action" class="btn btn-outline-light btn-sm rounded-pill px-3 shadow-sm hover-elevate">
                    <i class="fa-solid fa-arrow-right-from-bracket me-1"></i> Sign Out
                </a>
            </div>
        </div>
    </div>
</nav>
