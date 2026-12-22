
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UpdateStudent.aspx.cs" Inherits="StudentRegistration.UpdateStudent" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <title>Update Student</title>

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

        .btn-update {
            background: linear-gradient(135deg, #0d6efd, #171926);
            color: white;
            border: none;
            border-radius: 10px;
            padding: 12px 35px;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-update:hover {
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

        .search-box {
            background: #f8f9fa;
            padding: 18px;
            border-radius: 12px;
            border: 1px solid #e9ecef;
            margin-bottom: 25px;
        }

    </style>

</head>

<body>

    <form id="form1" runat="server">

        <div class="page-container">

            <div class="student-card">

                <!-- Header -->
                <div class="card-header-custom">

                    <i class="bi bi-pencil-square"></i>

                    <h2>Update Student</h2>

                    <p>Update student information in the system</p>

                </div>


                <!-- Form Body -->
                <div class="form-body">

                    <!-- Student ID / Search -->
                    <div class="search-box">

                        <div class="row align-items-end">

                            <div class="col-md-8">

                                <asp:Label
                                    ID="Label2"
                                    runat="server"
                                    Text="Student ID"
                                    CssClass="form-label">
                                </asp:Label>

                                <span class="required">*</span>

                                <div class="input-group">

                                    <span class="input-group-text">
                                        <i class="bi bi-person-badge"></i>
                                    </span>

                                    <asp:TextBox
                                        ID="txt_id"
                                        runat="server"
                                        CssClass="form-control"
                                        placeholder="Enter student ID"
                                        OnTextChanged="txt_id_TextChanged">
                                    </asp:TextBox>

                                </div>

                            </div>

                            <div class="col-md-4 mt-3 mt-md-0">

                                <asp:DropDownList
                                    ID="DropDownList1"
                                    runat="server"
                                    CssClass="form-select">

                                </asp:DropDownList>

                            </div>

                        </div>

                    </div>


                    <!-- Student Details -->
                    <div class="row g-4">

                        <!-- Name -->
                        <div class="col-md-6">

                            <asp:Label
                                ID="Label3"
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
                                ID="Label4"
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
                                <asp:ListItem Text="B.Com" Value="BCOM"></asp:ListItem>
                                <asp:ListItem Text="BA" Value="BA"></asp:ListItem>

                            </asp:DropDownList>

                        </div>


                        <!-- Mobile -->
                        <div class="col-md-6">

                            <asp:Label
                                ID="Label5"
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

                    </div>


                    <!-- Buttons -->
                    <div class="text-center mt-4">

                        <asp:Button
                            ID="Button1"
                            runat="server"
                            Text="Update Student"
                            OnClick="Button1_Click"
                            CssClass="btn btn-update me-2" />

                        <button
                            type="reset"
                            class="btn btn-outline-secondary btn-reset">

                            <i class="bi bi-arrow-counterclockwise"></i>

                            Reset

                        </button>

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
