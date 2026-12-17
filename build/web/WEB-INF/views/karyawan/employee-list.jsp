<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, kelas.Employee, fitur.Html" %>
<%
    pageContext.setAttribute("ctx", request.getContextPath());
    @SuppressWarnings("unchecked")
    List<Employee> employees = (List<Employee>) request.getAttribute("employees");
%>
<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="Daftar Karyawan"/>
</jsp:include>
<jsp:include page="../common/navbar.jsp">
    <jsp:param name="active" value="employee"/>
</jsp:include>

<main class="container flex-grow-1 py-4">

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h1 class="h3 mb-0">Daftar Karyawan</h1>
        <a class="btn btn-success" href="${ctx}/employee?action=new">+ Tambah Karyawan</a>
    </div>

    <% if (employees == null || employees.isEmpty()) { %>
        <div class="alert alert-secondary text-center">Belum ada data karyawan.</div>
    <% } else { %>
        <div class="card shadow-sm">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Nama</th>
                            <th>Departemen</th>
                            <th>Jabatan</th>
                            <th class="text-end">Gaji (Rp)</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                    <% for (Employee e : employees) {
                           String id = Html.esc(e.getEmpId());
                           String type = e.getClass().getSimpleName();
                           String label;
                           switch (type) {
                               case "Accountant": label = "Akuntan"; break;
                               case "ProjectManager": label = "Project Manager"; break;
                               case "Developer": label = "Developer"; break;
                               case "FreelanceDeveloper": label = "Freelance Developer"; break;
                               case "FreelanceProjectManager": label = "Freelance PM"; break;
                               default: label = type;
                           }
                    %>
                        <tr>
                            <td><%= id %></td>
                            <td><%= Html.esc(e.getName()) %></td>
                            <td><%= Html.esc(e.getDepartment()) %></td>
                            <td><span class="badge text-bg-light border"><%= Html.esc(label) %></span></td>
                            <td class="text-end"><%= Html.money(e.getSalary()) %></td>
                            <td class="text-nowrap">
                                <a class="btn btn-primary btn-sm"
                                   href="${ctx}/employee?action=detail&id=<%= java.net.URLEncoder.encode(e.getEmpId(), "UTF-8") %>">Detail</a>
                                <a class="btn btn-warning btn-sm"
                                   href="${ctx}/employee?action=edit&id=<%= java.net.URLEncoder.encode(e.getEmpId(), "UTF-8") %>">Edit</a>
                                <form class="d-inline" method="post" action="${ctx}/employee"
                                      onsubmit="return confirm('Hapus karyawan ini?');">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="<%= id %>">
                                    <button type="submit" class="btn btn-danger btn-sm">Hapus</button>
                                </form>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    <% } %>

</main>

<jsp:include page="../common/footer.jsp"/>
