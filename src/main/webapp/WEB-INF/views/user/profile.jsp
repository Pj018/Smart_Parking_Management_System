<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Profile - Smart Parking</title>
            <style>
                body {
                    background-color: #0d1b2a;
                    color: #e0e1dd;
                    font-family: Arial, sans-serif;
                    margin: 0;
                    padding: 0;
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
                    display: flex;
                    gap: 20px;
                    flex-wrap: wrap;
                }

                .card {
                    background-color: #1b263b;
                    padding: 20px;
                    border-radius: 8px;
                    flex: 1;
                    min-width: 300px;
                    border-top: 4px solid #e63946;
                }

                h2 {
                    color: #a8dadc;
                    border-bottom: 1px solid #415a77;
                    padding-bottom: 10px;
                    margin-top: 0;
                }

                .form-group {
                    margin-bottom: 15px;
                }

                label {
                    display: block;
                    margin-bottom: 5px;
                    color: #fff;
                }

                input[type="text"],
                input[type="password"],
                input[type="email"],
                select {
                    width: 100%;
                    padding: 10px;
                    border-radius: 4px;
                    border: 1px solid #415a77;
                    background-color: #0d1b2a;
                    color: white;
                    box-sizing: border-box;
                }

                .btn {
                    background-color: #e63946;
                    color: white;
                    padding: 10px 15px;
                    border: none;
                    border-radius: 4px;
                    cursor: pointer;
                    width: 100%;
                    margin-top: 10px;
                    font-weight: bold;
                }

                .btn:hover {
                    background-color: #d62828;
                }

                .btn-danger {
                    background-color: #d62828;
                    border: none;
                    padding: 5px 10px;
                    color: white;
                    border-radius: 3px;
                    cursor: pointer;
                    font-size: 12px;
                }

                .vehicle-list {
                    list-style: none;
                    padding: 0;
                    margin: 0;
                }

                .vehicle-item {
                    background-color: #0d1b2a;
                    padding: 10px;
                    margin-bottom: 10px;
                    border-radius: 4px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    border-left: 3px solid #2a9d8f;
                }

                .alert {
                    padding: 10px;
                    border-radius: 4px;
                    margin-bottom: 15px;
                    text-align: center;
                }

                .alert-success {
                    background-color: #2a9d8f;
                    color: white;
                }

                .alert-error {
                    background-color: #e63946;
                    color: white;
                }
            </style>
        </head>

        <body>
            <header>
                <h1>Smart Parking</h1>
                <nav>
                    <a href="/user/dashboard">Dashboard</a>
                    <a href="/user/slots">Book Slot</a>
                    <a href="/user/mybookings">My Bookings</a>
                    <a href="/user/profile">Profile</a>
                    <a href="/auth/logout">Logout</a>
                </nav>
            </header>

            <div class="container">
                <!-- Profile Photo Card -->
                <div class="card" style="flex: 0 0 300px; text-align: center;">
                    <h2>Profile Photo</h2>
                    <c:if test="${param.success == 'photo_updated'}">
                        <div class="alert alert-success">Photo updated!</div>
                    </c:if>

                    <div style="margin: 20px 0;">
                        <img id="profilePreview"
                            src="${not empty user.profileImage ? '/uploads/profile/'.concat(user.profileImage) : 'https://ui-avatars.com/api/?name='.concat(user.name).concat('&background=2a9d8f&color=fff&size=150')}"
                            style="width: 150px; height: 150px; border-radius: 50%; object-fit: cover; border: 4px solid #415a77; box-shadow: 0 5px 15px rgba(0,0,0,0.3);" />
                    </div>

                    <form action="/user/uploadProfilePhoto" method="post" enctype="multipart/form-data">
                        <div class="form-group" style="margin-top: 15px;">
                            <label for="photoUpload" class="btn"
                                style="background-color: #415a77; padding: 8px; display: inline-block; cursor: pointer;">
                                <i class="fa-solid fa-camera"></i> Change Photo
                            </label>
                            <input type="file" id="photoUpload" name="photo" accept="image/*" style="display: none;"
                                onchange="previewImage(this)" />
                        </div>
                        <button type="submit" id="savePhotoBtn" class="btn"
                            style="display: none; background-color: #2a9d8f;">Save New Photo</button>
                    </form>

                    <script>
                        function previewImage(input) {
                            if (input.files && input.files[0]) {
                                var reader = new FileReader();
                                reader.onload = function (e) {
                                    document.getElementById('profilePreview').src = e.target.result;
                                    document.getElementById('savePhotoBtn').style.display = 'block';
                                }
                                reader.readAsDataURL(input.files[0]);
                            }
                        }
                    </script>
                </div>

                <!-- Profile Info Card -->
                <div class="card">
                    <h2>Personal Information</h2>
                    <c:if test="${param.success == 'profile'}">
                        <div class="alert alert-success">Profile updated successfully.</div>
                    </c:if>
                    <form action="/user/profile/update" method="post">
                        <input type="hidden" name="email" value="${user.email}" />
                        <div class="form-group">
                            <label>Email (Cannot be changed)</label>
                            <input type="email" value="${user.email}" disabled />
                        </div>
                        <div class="form-group">
                            <label>Full Name</label>
                            <input type="text" name="name" value="${user.name}" required />
                        </div>
                        <div class="form-group">
                            <label>Phone Number</label>
                            <input type="text" name="phone" value="${user.phone}" required />
                        </div>
                        <button type="submit" class="btn">Update Profile</button>
                    </form>

                    <h2 style="margin-top: 30px;">Change Password</h2>
                    <c:if test="${param.success == 'password'}">
                        <div class="alert alert-success">Password updated successfully.</div>
                    </c:if>
                    <c:if test="${param.error == 'password'}">
                        <div class="alert alert-error">Incorrect old password .</div>
                    </c:if>
                    <form action="/user/profile/password" method="post">
                        <div class="form-group">
                            <label>Current Password</label>
                            <input type="password" name="oldPassword" required />
                        </div>
                        <div class="form-group">
                            <label>New Password</label>
                            <input type="password" name="newPassword" required />
                        </div>
                        <button type="submit" class="btn">Change Password</button>
                    </form>
                </div>

                <!-- Vehicles Card -->
                <div class="card">
                    <h2>My Vehicles</h2>
                    <c:if test="${param.success == 'vehicle'}">
                        <div class="alert alert-success">Vehicle added successfully.</div>
                    </c:if>
                    <c:if test="${param.success == 'vehicle_delete'}">
                        <div class="alert alert-success">Vehicle deleted successfully.</div>
                    </c:if>

                    <ul class="vehicle-list">
                        <c:if test="${empty vehicles}">
                            <li class="vehicle-item"
                                style="justify-content: center; text-align: center; border-left: none;">No vehicles
                                added yet.</li>
                        </c:if>
                        <c:forEach var="v" items="${vehicles}">
                            <li class="vehicle-item">
                                <div>
                                    <strong>${v.plateNumber}</strong> - ${v.brand} (${v.color}) <br />
                                    <small style="color:#a8dadc;">${v.type}</small>
                                </div>
                                <form action="/user/vehicle/delete" method="post" style="margin: 0;">
                                    <input type="hidden" name="id" value="${v.id}" />
                                    <button type="submit" class="btn-danger"
                                        onclick="return confirm('Delete this vehicle?');">Delete</button>
                                </form>
                            </li>
                        </c:forEach>
                    </ul>

                    <h2 style="margin-top: 30px;">Add New Vehicle</h2>
                    <form action="/user/vehicle/add" method="post">
                        <div class="form-group">
                            <label>Plate Number</label>
                            <input type="text" name="plateNumber" placeholder="e.g. TN-09-AB-1234" required />
                        </div>
                        <div class="form-group">
                            <label>Vehicle Type</label>
                            <select name="type" required>
                                <option value="CAR">CAR</option>
                                <option value="BIKE">BIKE</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Brand</label>
                            <input type="text" name="brand" placeholder="e.g. Maruti Swift" required />
                        </div>
                        <div class="form-group">
                            <label>Color</label>
                            <input type="text" name="color" placeholder="e.g. Red" required />
                        </div>
                        <button type="submit" class="btn" style="background-color: #2a9d8f;">Add Vehicle</button>
                    </form>
                </div>
            </div>
        </body>

        </html>