<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Manage Users</title>
            <style>
                body {
                    background-color: #0d1b2a;
                    color: #e0e1dd;
                    font-family: Arial, sans-serif;
                    margin: 0;
                    padding: 0;
                }

                .search-container {
                    margin-bottom: 20px;
                    position: relative;
                    width: fit-content;
                    float: left;
                }

                .search-container input {
                    background: #1b263b;
                    border: 1px solid #415a77;
                    color: white;
                    padding: 10px 15px 10px 40px;
                    border-radius: 20px;
                    width: 300px;
                    outline: none;
                    transition: 0.3s;
                }

                .search-container input:focus {
                    border-color: #e63946;
                    box-shadow: 0 0 10px rgba(230, 57, 70, 0.2);
                    width: 350px;
                }

                .search-container i {
                    position: absolute;
                    left: 15px;
                    top: 52%;
                    transform: translateY(-50%);
                    color: #a8dadc;
                }

                header {
                    background-color: #1b263b;
                    padding: 15px 30px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    border-bottom: 3px solid #e63946;
                }

                header h1 {
                    margin: 0;
                    color: #e63946;
                    display: flex;
                    align-items: center;
                    gap: 15px;
                }
                .admin-avatar {
                    width: 35px;
                    height: 35px;
                    border-radius: 50%;
                    border: 2px solid #e63946;
                    object-fit: cover;
                }

                nav a {
                    color: #a8dadc;
                    text-decoration: none;
                    margin-left: 20px;
                    font-weight: bold;
                }

                nav a:hover {
                    color: #ffffff;
                }

                .container {
                    padding: 30px;
                    max-width: 1200px;
                    margin: auto;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                    margin-top: 15px;
                    background-color: #1b263b;
                    border-radius: 8px;
                    overflow: hidden;
                }

                th,
                td {
                    padding: 15px;
                    text-align: left;
                    border-bottom: 1px solid #415a77;
                }

                th {
                    background-color: #415a77;
                    color: white;
                }

                h2 {
                    color: #a8dadc;
                }

                .btn-action {
                    padding: 6px 12px;
                    border: none;
                    border-radius: 4px;
                    cursor: pointer;
                    font-weight: bold;
                    color: white;
                    text-decoration: none;
                    display: inline-block;
                }

                .btn-block {
                    background-color: #e63946;
                }

                .btn-unblock {
                    background-color: #2a9d8f;
                }

                .role-badge {
                    padding: 4px 8px;
                    border-radius: 4px;
                    font-size: 12px;
                    font-weight: bold;
                    background-color: #415a77;
                    color: white;
                }

                .btn-add {
                    background-color: #a8dadc;
                    color: #0d1b2a;
                    padding: 10px 20px;
                    border: none;
                    border-radius: 8px;
                    cursor: pointer;
                    font-weight: bold;
                    float: right;
                    margin-bottom: 20px;
                    text-decoration: none;
                    transition: 0.3s;
                }

                .btn-add:hover {
                    background-color: #457b9d;
                    color: white;
                }

                /* Modal styling */
                .modal {
                    display: none;
                    position: fixed;
                    z-index: 1000;
                    left: 0;
                    top: 0;
                    width: 100%;
                    height: 100%;
                    background-color: rgba(0, 0, 0, 0.7);
                }

                .modal-content {
                    background-color: #1b263b;
                    margin: 10% auto;
                    padding: 30px;
                    border-radius: 12px;
                    width: 400px;
                    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.5);
                }

                .modal-content h3 {
                    margin-top: 0;
                    color: #e63946;
                }

                .form-group {
                    margin-bottom: 15px;
                }

                .form-group label {
                    display: block;
                    margin-bottom: 5px;
                    font-size: 14px;
                }

                .form-group input {
                    width: 100%;
                    padding: 10px;
                    border-radius: 6px;
                    border: 1px solid #415a77;
                    background-color: #0d1b2a;
                    color: white;
                    box-sizing: border-box;
                }

                .modal-footer {
                    display: flex;
                    justify-content: flex-end;
                    gap: 10px;
                    margin-top: 20px;
                }

                .btn-save {
                    background-color: #2a9d8f;
                    color: white;
                    border: none;
                    padding: 10px 20px;
                    border-radius: 6px;
                    cursor: pointer;
                    font-weight: bold;
                }

                .btn-cancel {
                    background-color: #457b9d;
                    color: white;
                    border: none;
                    padding: 10px 20px;
                    border-radius: 6px;
                    cursor: pointer;
                }
            </style>
        </head>

        <body>
            <header>
                <h1>
                    <img src="${not empty user.profileImage ? '/uploads/profile/'.concat(user.profileImage) : 'https://ui-avatars.com/api/?name='.concat(user.name).concat('&background=e63946&color=ffffff')}" 
                         class="admin-avatar" alt="Admin">
                    Hi, ${user.name}
                </h1>
                <nav>
                    <a href="/admin/dashboard">Dashboard</a>
                    <a href="/admin/users">Manage Users</a>
                    <a href="/admin/bookings">All Bookings</a>
                    <a href="/admin/slots">Manage Slots</a>
                    <a href="/admin/reports">Reports</a>
                    <a href="/admin/reviews">Reviews</a>
                    <a href="/admin/profile">Profile</a>
                    <a href="/auth/logout">Logout</a>
                </nav>
            </header>

            <div class="container">
                <div style="overflow: hidden; margin-top: 20px;">
                    <div class="search-container">
                        <i class="fa fa-search"></i>
                        <input type="text" id="userSearch" placeholder="Search by Name, Email or Phone..." onkeyup="filterUsers()">
                    </div>
                    <button class="btn-add"
                        onclick="document.getElementById('addOperatorModal').style.display='block'">+ Add
                        Operator</button>
                </div>

                <c:if test="${param.success eq 'operator_added'}">
                    <div
                        style="background-color: rgba(42, 157, 143, 0.2); color: #2a9d8f; padding: 15px; border-radius: 8px; margin-bottom: 20px; font-weight: bold; border: 1px solid #2a9d8f;">
                        Success: New Operator has been added successfully!
                    </div>
                </c:if>
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Role</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                    <c:forEach var="u" items="${users}">
                        <tr>
                            <td>${u.id}</td>
                            <td>${u.name}</td>
                            <td>${u.email}</td>
                            <td>${u.phone}</td>
                            <td><span class="role-badge">${u.role}</span></td>
                            <td>
                                <c:if test="${u.active}"><span style="color: #2a9d8f; font-weight:bold;">Active</span>
                                </c:if>
                                <c:if test="${!u.active}"><span style="color: #e63946; font-weight:bold;">Blocked</span>
                                </c:if>
                            </td>
                            <td>
                                <c:if test="${u.role != 'ADMIN'}">
                                    <form action="/admin/users/toggleStatus" method="post" style="margin:0;">
                                        <input type="hidden" name="id" value="${u.id}" />
                                        <c:if test="${u.active}">
                                            <button type="submit" class="btn-action btn-block">Block</button>
                                        </c:if>
                                        <c:if test="${!u.active}">
                                            <button type="submit" class="btn-action btn-unblock">Unblock</button>
                                        </c:if>
                                    </form>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </div>

            <!-- Add Operator Modal -->
            <div id="addOperatorModal" class="modal">
                <div class="modal-content">
                    <h3>Register New Operator</h3>
                    <form action="/admin/users/addOperator" method="post">
                        <div class="form-group">
                            <label>Full Name</label>
                            <input type="text" name="name" required placeholder="Enter full name">
                        </div>
                        <div class="form-group">
                            <label>Email Address</label>
                            <input type="email" name="email" required placeholder="operator@nexus.com">
                        </div>
                        <div class="form-group">
                            <label>Phone Number</label>
                            <input type="tel" name="phone" required placeholder="9876543210">
                        </div>
                        <div class="form-group">
                            <label>Login Password</label>
                            <input type="password" name="password" required placeholder="Create password">
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn-cancel"
                                onclick="document.getElementById('addOperatorModal').style.display='none'">Cancel</button>
                            <button type="submit" class="btn-save">Create Operator</button>
                        </div>
                    </form>
                </div>
            </div>

            <script>
                function filterUsers() {
                    let input = document.getElementById('userSearch');
                    let filter = input.value.toUpperCase();
                    let table = document.querySelector('table');
                    let tr = table.getElementsByTagName('tr');

                    for (let i = 1; i < tr.length; i++) {
                        let rowMatch = false;
                        let tds = tr[i].getElementsByTagName('td');
                        
                        // Search in Name (index 1), Email (index 2), and Phone (index 3)
                        for (let j = 1; j <= 3; j++) {
                            if (tds[j]) {
                                let txtValue = tds[j].textContent || tds[j].innerText;
                                if (txtValue.toUpperCase().indexOf(filter) > -1) {
                                    rowMatch = true;
                                    break;
                                }
                            }
                        }
                        tr[i].style.display = rowMatch ? "" : "none";
                    }
                }

                // Close modal when clicking outside
                window.onclick = function (event) {
                    var modal = document.getElementById('addOperatorModal');
                    if (event.target == modal) {
                        modal.style.display = "none";
                    }
                }
            </script>
        </body>

        </html>