 <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddStudent.aspx.cs" Inherits="StudentRegistration.AddStudent" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Student</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

    <style>

        body {
            background: linear-gradient(135deg, #eef2ff, #f8f9fa);
            min-height: 100vh;
            font-family: Arial, sans-serif;
        }

        .page-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 15px;
        }

        .student-card {
            width: 100%;
            max-width: 750px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.12);
            overflow: hidden;
        }

        .card-header-custom {
            background: linear-gradient(135deg, #0d6efd, #171926);
            color: white;
            padding: 30px;
            text-align: center;
        }

        .card-header-custom i {
            font-size: 45px;
        }

        .card-header-custom h2 {
            margin-top: 10px;
            margin-bottom: 5px;
            font-weight: 700;
        }

        .card-header-custom p {
            margin: 0;
            opacity: 0.9;
        }

        .form-body {
            padding: 35px;
        }

        .form-label {
            font-weight: 600;
            color: #343a40;
        }

        .form-control,
        .form-select {
            border-radius: 10px;
            padding: 11px 14px;
            border: 1px solid #ced4da;
            transition: 0.3s;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #4f46e5;
            box-shadow: 0 0 0 0.2rem rgba(79, 70, 229, 0.15);
        }

        .input-group-text {
            background: #f1f3f5;
            border-radius: 10px 0 0 10px;
        }

        .input-group .form-control {
            border-radius: 0 10px 10px 0;
        }

        .btn-save {
            background: linear-gradient(135deg, #0d6efd, #171926);
            color: white;
            border: none;
            border-radius: 10px;
            padding: 12px 35px;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-save:hover {
            transform: translateY(-2px);
            box-shadow: 0 7px 18px rgba(13, 110, 253, 0.3);
            color: white;
        }

        .btn-reset {
            border-radius: 10px;
            padding: 12px 30px;
            font-weight: 600;
        }

        .message {
            display: block;
            margin-top: 20px;
            text-align: center;
            font-weight: 600;
        }

        .required {
            color: red;
        }

    </style>
</head>

<body>

    <form id="form1" runat="server">

        <div class="page-container">

            <div class="student-card">

                <!-- Header -->
                <div class="card-header-custom">

                    <i class="bi bi-person-plus-fill"></i>

                    <h2>Student Registration</h2>

                    <p>Add a new student to the system</p>

                </div>


                <!-- Form -->
                <div class="form-body">

                    <div class="row g-4">

                        <!-- Name -->
                        <div class="col-md-6">

                            <asp:Label
                                ID="Label2"
                                runat="server"
                                Text="Student Name"
                                CssClass="form-label">
                            </asp:Label>

                            <span class="required">*</span>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="bi bi-person"></i>
                                </span>

                                <asp:TextBox
                                    ID="txt_name"
                                    runat="server"
                                    CssClass="form-control"
                                    placeholder="Enter student name">
                                </asp:TextBox>

                            </div>

                        </div>


                        <!-- Course -->
                        <div class="col-md-6">

                            <asp:Label
                                ID="Label3"
                                runat="server"
                                Text="Course"
                                CssClass="form-label">
                            </asp:Label>

                            <span class="required">*</span>

                            <asp:DropDownList
                                ID="dd_course"
                                runat="server"
                                CssClass="form-select">

                                <asp:ListItem Text="-- Select Course --" Value=""></asp:ListItem>
                                <asp:ListItem Text="BCA" Value="BCA"></asp:ListItem>
                                <asp:ListItem Text="BBA" Value="BBA"></asp:ListItem>
                                <asp:ListItem Text="B.Com" Value="BCom"></asp:ListItem>
                                <asp:ListItem Text="BA" Value="BA"></asp:ListItem>

                            </asp:DropDownList>

                        </div>


                        <!-- Mobile -->
                        <div class="col-md-6">

                            <asp:Label
                                ID="Label4"
                                runat="server"
                                Text="Mobile Number"
                                CssClass="form-label">
                            </asp:Label>

                            <span class="required">*</span>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="bi bi-phone"></i>
                                </span>

                                <asp:TextBox
                                    ID="txt_mobile"
                                    runat="server"
                                    CssClass="form-control"
                                    placeholder="Enter mobile number">
                                </asp:TextBox>

                            </div>

                        </div>


                        <!-- Email -->
                        <div class="col-md-6">

                            <asp:Label
                                ID="Label5"
                                runat="server"
                                Text="Email"
                                CssClass="form-label">
                            </asp:Label>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="bi bi-envelope"></i>
                                </span>

                                <asp:TextBox
                                    ID="txt_email"
                                    runat="server"
                                    CssClass="form-control"
                                    placeholder="Enter email"></asp:TextBox>

                            </div>

                        </div>


                        <!-- Address -->
                        <div class="col-12">

                            <asp:Label
                                ID="Label6"
                                runat="server"
                                Text="Address"
                                CssClass="form-label">
                            </asp:Label>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="bi bi-geo-alt"></i>
                                </span>

                                <asp:TextBox
                                    ID="txt_address"
                                    runat="server"
                                    CssClass="form-control"
                                    placeholder="Enter address"></asp:TextBox>

                            </div>

                        </div>


                        <!-- City -->
                        <div class="col-md-6">

                            <asp:Label
                                ID="Label7"
                                runat="server"
                                Text="City"
                                CssClass="form-label">
                            </asp:Label>

                            <div class="input-group">

                                <span class="input-group-text">
                                    <i class="bi bi-building"></i>
                                </span>

                                <asp:TextBox
                                    ID="txt_city"
                                    runat="server"
                                    CssClass="form-control"
                                    placeholder="Enter city"></asp:TextBox>

                            </div>

                        </div>

                    </div>


                    <!-- Buttons -->
                    <div class="text-center mt-4">

                        <asp:Button
                            ID="Button1"
                            runat="server"
                            Text="Save Student"
                            OnClick="Button1_Click"
                            CssClass="btn btn-save me-2" />

                        <button
                            type="reset"
                            class="btn btn-outline-secondary btn-reset">

                            <i class="bi bi-arrow-counterclockwise"></i>
                            Reset</button>

                    </div>


                    <!-- Message -->
                    <asp:Label
                        ID="Label1"
                        runat="server"
                        CssClass="message">
                    </asp:Label>

                </div>

            </div>

        </div>

    </form>


    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>