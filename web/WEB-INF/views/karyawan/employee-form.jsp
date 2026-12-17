<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, kelas.*, fitur.Html" %>
<%--
    Form tambah / ubah karyawan.
    Atribut dari EmployeeServlet:
      employee  : objek karyawan (hanya saat edit)
      role      : jenis karyawan
      editMode  : true kalau sedang mengubah data
      error     : pesan kesalahan (kalau input tidak valid)
--%>
<%
    pageContext.setAttribute("ctx", request.getContextPath());
    boolean editMode = Boolean.TRUE.equals(request.getAttribute("editMode"));
    String role = (String) request.getAttribute("role");
    if (role == null) role = "ACCOUNTANT";
    String error = (String) request.getAttribute("error");
    Employee emp = (Employee) request.getAttribute("employee");

    // Nilai isian: dari input yang tadi dikirim (kalau error), atau dari objek (kalau edit)
    String[] names = {"empId", "name", "department", "salary", "leaveQuota", "accountingPeriod",
        "budgetLimit", "managedProject", "projectDeadline", "programmingLanguage",
        "portofolio", "clientName", "contractDuration", "contractEndDate"};
    Map<String, String> v = new HashMap<>();
    if (error != null) {
        for (String n : names) v.put(n, request.getParameter(n));
    } else if (editMode && emp != null) {
        v.put("empId", emp.getEmpId());
        v.put("name", emp.getName());
        v.put("department", emp.getDepartment());
        v.put("salary", String.valueOf(emp.getSalary()));
        if (emp instanceof Accountant) {
            Accountant a = (Accountant) emp;
            v.put("accountingPeriod", a.getAccountingPeriod());
            v.put("budgetLimit", String.valueOf(a.getBudgetLimit()));
            v.put("leaveQuota", String.valueOf(a.getLeaveQuota()));
        } else if (emp instanceof ProjectManager) {
            ProjectManager p = (ProjectManager) emp;
            v.put("managedProject", p.getManagedProject());
            v.put("projectDeadline", p.getProjectDeadline() == null ? "" : p.getProjectDeadline().toString());
            v.put("leaveQuota", String.valueOf(p.getLeaveQuota()));
        } else if (emp instanceof Developer) {
            Developer d = (Developer) emp;
            v.put("programmingLanguage", d.getProgrammingLanguage());
            v.put("leaveQuota", String.valueOf(d.getLeaveQuota()));
        } else if (emp instanceof FreelanceDeveloper) {
            FreelanceDeveloper fd = (FreelanceDeveloper) emp;
            v.put("programmingLanguage", fd.getProgrammingLanguage());
            v.put("portofolio", fd.getPortofolio());
        } else if (emp instanceof FreelanceProjectManager) {
            FreelanceProjectManager fp = (FreelanceProjectManager) emp;
            v.put("managedProject", fp.getManagedProject());
            v.put("clientName", fp.getClientName());
        }
        if (emp instanceof Freelancer) {
            Freelancer f = (Freelancer) emp;
            v.put("contractDuration", String.valueOf(f.getContractDuration()));
            v.put("contractEndDate", f.getContractEndDate() == null ? "" : f.getContractEndDate().toString());
        }
    }
    String formTitle = editMode ? "Ubah Karyawan" : "Tambah Karyawan";
%>
<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="<%= formTitle %>"/>
</jsp:include>
<jsp:include page="../common/navbar.jsp">
    <jsp:param name="active" value="employee"/>
</jsp:include>

<main class="container flex-grow-1 py-4" style="max-width: 720px;">
    <h1 class="h3 mb-3"><%= formTitle %></h1>

    <div class="card shadow-sm">
        <div class="card-body">

            <% if (error != null) { %>
                <div class="alert alert-danger" role="alert"><%= Html.esc(error) %></div>
            <% } %>

            <form method="post" action="${ctx}/employee">
                <input type="hidden" name="action" value="save">
                <input type="hidden" name="editMode" value="<%= editMode %>">

                <%-- Jabatan: saat edit dikunci, nilainya dikirim lewat input tersembunyi --%>
                <div class="mb-3">
                    <label for="role" class="form-label">Jabatan</label>
                    <% if (editMode) { %>
                        <input type="hidden" name="role" value="<%= Html.esc(role) %>">
                    <% } %>
                    <select class="form-select" id="role" <%= editMode ? "disabled" : "name=\"role\"" %>>
                        <% String[] roles = {"ACCOUNTANT", "PROJECT_MANAGER", "DEVELOPER",
                                             "FREELANCE_DEVELOPER", "FREELANCE_PROJECT_MANAGER"};
                           for (String r : roles) { %>
                            <option value="<%= r %>" <%= r.equals(role) ? "selected" : "" %>><%= Html.roleLabel(r) %></option>
                        <% } %>
                    </select>
                </div>

                <%-- ===== Data umum ===== --%>
                <div class="mb-3">
                    <label for="empId" class="form-label">ID Karyawan</label>
                    <input type="text" class="form-control" id="empId" name="empId" maxlength="10" required
                           value="<%= Html.esc(v.get("empId")) %>" <%= editMode ? "readonly" : "" %>>
                    <% if (editMode) { %><div class="form-text">ID tidak bisa diubah.</div><% } %>
                </div>

                <div class="mb-3">
                    <label for="name" class="form-label">Nama</label>
                    <input type="text" class="form-control" id="name" name="name" maxlength="100" required
                           value="<%= Html.esc(v.get("name")) %>">
                </div>

                <div class="mb-3">
                    <label for="department" class="form-label">Departemen</label>
                    <input type="text" class="form-control" id="department" name="department" required
                           value="<%= Html.esc(v.get("department")) %>">
                    <div class="form-text">Harus sama dengan departemen di data master (mis. IT, Manajemen, Keuangan).</div>
                </div>

                <div class="mb-3">
                    <label for="salary" class="form-label">Gaji (Rp)</label>
                    <input type="number" class="form-control" id="salary" name="salary" min="0" step="0.01" required
                           value="<%= Html.esc(v.get("salary")) %>">
                </div>

                <%-- ===== Data khusus jabatan (tampil/sembunyi lewat JavaScript) ===== --%>
                <h2 class="h6 mt-4 pt-3 border-top">Data Khusus Jabatan</h2>

                <div class="role-section" data-roles="ACCOUNTANT">
                    <div class="mb-3">
                        <label for="accountingPeriod" class="form-label">Periode Akuntansi</label>
                        <input type="text" class="form-control" id="accountingPeriod" name="accountingPeriod" required
                               placeholder="mis. Desember 2026" value="<%= Html.esc(v.get("accountingPeriod")) %>">
                    </div>
                    <div class="mb-3">
                        <label for="budgetLimit" class="form-label">Batas Anggaran (Rp)</label>
                        <input type="number" class="form-control" id="budgetLimit" name="budgetLimit" min="0" step="0.01" required
                               value="<%= Html.esc(v.get("budgetLimit")) %>">
                    </div>
                </div>

                <div class="role-section" data-roles="PROJECT_MANAGER,FREELANCE_PROJECT_MANAGER">
                    <div class="mb-3">
                        <label for="managedProject" class="form-label">Proyek yang Dikelola</label>
                        <input type="text" class="form-control" id="managedProject" name="managedProject" required
                               value="<%= Html.esc(v.get("managedProject")) %>">
                    </div>
                </div>

                <div class="role-section" data-roles="PROJECT_MANAGER">
                    <div class="mb-3">
                        <label for="projectDeadline" class="form-label">Deadline Proyek</label>
                        <input type="date" class="form-control" id="projectDeadline" name="projectDeadline" required
                               value="<%= Html.esc(v.get("projectDeadline")) %>">
                    </div>
                </div>

                <div class="role-section" data-roles="FREELANCE_PROJECT_MANAGER">
                    <div class="mb-3">
                        <label for="clientName" class="form-label">Nama Klien</label>
                        <input type="text" class="form-control" id="clientName" name="clientName" required
                               value="<%= Html.esc(v.get("clientName")) %>">
                    </div>
                </div>

                <div class="role-section" data-roles="DEVELOPER,FREELANCE_DEVELOPER">
                    <div class="mb-3">
                        <label for="programmingLanguage" class="form-label">Bahasa Pemrograman</label>
                        <input type="text" class="form-control" id="programmingLanguage" name="programmingLanguage" required
                               value="<%= Html.esc(v.get("programmingLanguage")) %>">
                    </div>
                </div>

                <div class="role-section" data-roles="FREELANCE_DEVELOPER">
                    <div class="mb-3">
                        <label for="portofolio" class="form-label">Portofolio</label>
                        <input type="text" class="form-control" id="portofolio" name="portofolio" required
                               placeholder="mis. github.com/nama" value="<%= Html.esc(v.get("portofolio")) %>">
                    </div>
                </div>

                <div class="role-section" data-roles="ACCOUNTANT,PROJECT_MANAGER,DEVELOPER">
                    <div class="mb-3">
                        <label for="leaveQuota" class="form-label">Kuota Cuti</label>
                        <input type="number" class="form-control" id="leaveQuota" name="leaveQuota" min="0" step="1" required
                               value="<%= Html.esc(v.get("leaveQuota")) %>">
                    </div>
                </div>

                <div class="role-section" data-roles="FREELANCE_DEVELOPER,FREELANCE_PROJECT_MANAGER">
                    <div class="mb-3">
                        <label for="contractDuration" class="form-label">Durasi Kontrak (hari)</label>
                        <input type="number" class="form-control" id="contractDuration" name="contractDuration" min="1" step="1" required
                               value="<%= Html.esc(v.get("contractDuration")) %>">
                    </div>
                    <div class="mb-3">
                        <label for="contractEndDate" class="form-label">Akhir Kontrak</label>
                        <input type="date" class="form-control" id="contractEndDate" name="contractEndDate" required
                               value="<%= Html.esc(v.get("contractEndDate")) %>">
                    </div>
                </div>

                <div class="d-flex gap-2 mt-4">
                    <button type="submit" class="btn btn-success">Simpan</button>
                    <a class="btn btn-secondary" href="${ctx}/employee">Batal</a>
                </div>
            </form>
        </div>
    </div>
</main>

<script>
    // Tampilkan hanya bagian form yang sesuai jabatan.
    // Input di bagian yang disembunyikan di-disable supaya tidak ikut dikirim
    // dan tidak memicu validasi "required".
    function applyRole() {
        var current = document.getElementById('role').value;
        document.querySelectorAll('.role-section').forEach(function (sec) {
            var roles = sec.getAttribute('data-roles').split(',');
            var show = roles.indexOf(current) !== -1;
            sec.style.display = show ? '' : 'none';
            sec.querySelectorAll('input, select').forEach(function (el) {
                el.disabled = !show;
            });
        });
    }
    document.getElementById('role').addEventListener('change', applyRole);
    applyRole();
</script>

<jsp:include page="../common/footer.jsp"/>
