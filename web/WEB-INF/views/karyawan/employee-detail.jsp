<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="kelas.*, fitur.Html" %>
<%--
    Detail satu karyawan.
    Atribut dari EmployeeServlet:
      employee : objek karyawan
      role     : jenis karyawan
--%>
<%
    pageContext.setAttribute("ctx", request.getContextPath());
    Employee emp = (Employee) request.getAttribute("employee");
    String role = (String) request.getAttribute("role");
    String dash = "-";
%>
<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="Detail Karyawan"/>
</jsp:include>
<jsp:include page="../common/navbar.jsp">
    <jsp:param name="active" value="employee"/>
</jsp:include>

<main class="container flex-grow-1 py-4" style="max-width: 720px;">
    <h1 class="h3 mb-3">Detail Karyawan</h1>

    <div class="card shadow-sm">
        <div class="card-body">
            <span class="badge text-bg-secondary mb-2"><%= Html.esc(Html.roleLabel(role)) %></span>

            <dl class="row mb-0">
                <dt class="col-sm-4">ID</dt>
                <dd class="col-sm-8"><%= Html.esc(emp.getEmpId()) %></dd>
                <dt class="col-sm-4">Nama</dt>
                <dd class="col-sm-8"><%= Html.esc(emp.getName()) %></dd>
                <dt class="col-sm-4">Departemen</dt>
                <dd class="col-sm-8"><%= Html.esc(emp.getDepartment()) %></dd>
                <dt class="col-sm-4">Gaji</dt>
                <dd class="col-sm-8">Rp <%= Html.money(emp.getSalary()) %></dd>
            </dl>

            <h2 class="h6 mt-4 pt-3 border-top">Data Khusus Jabatan</h2>
            <dl class="row mb-0">
            <% if (emp instanceof Accountant) { Accountant a = (Accountant) emp; %>
                <dt class="col-sm-4">Periode Akuntansi</dt>
                <dd class="col-sm-8"><%= Html.esc(a.getAccountingPeriod() == null ? dash : a.getAccountingPeriod()) %></dd>
                <dt class="col-sm-4">Batas Anggaran</dt>
                <dd class="col-sm-8">Rp <%= Html.money(a.getBudgetLimit()) %></dd>
                <dt class="col-sm-4">Kuota Cuti</dt>
                <dd class="col-sm-8"><%= a.getLeaveQuota() %></dd>
            <% } else if (emp instanceof ProjectManager) { ProjectManager p = (ProjectManager) emp; %>
                <dt class="col-sm-4">Proyek yang Dikelola</dt>
                <dd class="col-sm-8"><%= Html.esc(p.getManagedProject() == null ? dash : p.getManagedProject()) %></dd>
                <dt class="col-sm-4">Deadline Proyek</dt>
                <dd class="col-sm-8"><%= p.getProjectDeadline() == null ? dash : p.getProjectDeadline() %></dd>
                <dt class="col-sm-4">Kuota Cuti</dt>
                <dd class="col-sm-8"><%= p.getLeaveQuota() %></dd>
            <% } else if (emp instanceof Developer) { Developer d = (Developer) emp; %>
                <dt class="col-sm-4">Bahasa Pemrograman</dt>
                <dd class="col-sm-8"><%= Html.esc(d.getProgrammingLanguage() == null ? dash : d.getProgrammingLanguage()) %></dd>
                <dt class="col-sm-4">Kuota Cuti</dt>
                <dd class="col-sm-8"><%= d.getLeaveQuota() %></dd>
            <% } else if (emp instanceof FreelanceDeveloper) { FreelanceDeveloper fd = (FreelanceDeveloper) emp; %>
                <dt class="col-sm-4">Bahasa Pemrograman</dt>
                <dd class="col-sm-8"><%= Html.esc(fd.getProgrammingLanguage() == null ? dash : fd.getProgrammingLanguage()) %></dd>
                <dt class="col-sm-4">Portofolio</dt>
                <dd class="col-sm-8"><%= Html.esc(fd.getPortofolio() == null ? dash : fd.getPortofolio()) %></dd>
            <% } else if (emp instanceof FreelanceProjectManager) { FreelanceProjectManager fp = (FreelanceProjectManager) emp; %>
                <dt class="col-sm-4">Proyek yang Dikelola</dt>
                <dd class="col-sm-8"><%= Html.esc(fp.getManagedProject() == null ? dash : fp.getManagedProject()) %></dd>
                <dt class="col-sm-4">Nama Klien</dt>
                <dd class="col-sm-8"><%= Html.esc(fp.getClientName() == null ? dash : fp.getClientName()) %></dd>
            <% } %>
            </dl>

            <% if (emp instanceof Freelancer) { Freelancer f = (Freelancer) emp; %>
                <h2 class="h6 mt-4 pt-3 border-top">Kontrak</h2>
                <dl class="row mb-0">
                    <dt class="col-sm-4">Durasi Kontrak</dt>
                    <dd class="col-sm-8"><%= f.getContractDuration() %> hari</dd>
                    <dt class="col-sm-4">Akhir Kontrak</dt>
                    <dd class="col-sm-8"><%= f.getContractEndDate() == null ? dash : f.getContractEndDate() %></dd>
                    <dt class="col-sm-4">Status Kontrak</dt>
                    <dd class="col-sm-8"><%= Html.esc(f.checkContractStatus()) %></dd>
                    <dt class="col-sm-4">Total Bayar Kontrak</dt>
                    <dd class="col-sm-8">Rp <%= Html.money(f.calculateContractPayment()) %></dd>
                </dl>
            <% } %>

            <div class="d-flex gap-2 mt-4">
                <a class="btn btn-warning"
                   href="${ctx}/employee?action=edit&id=<%= java.net.URLEncoder.encode(emp.getEmpId(), "UTF-8") %>">Edit</a>
                <form method="post" action="${ctx}/employee" class="m-0"
                      onsubmit="return confirm('Hapus karyawan ini?');">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" value="<%= Html.esc(emp.getEmpId()) %>">
                    <button type="submit" class="btn btn-danger">Hapus</button>
                </form>
                <a class="btn btn-secondary" href="${ctx}/employee">Kembali</a>
            </div>
        </div>
    </div>
</main>

<jsp:include page="../common/footer.jsp"/>
