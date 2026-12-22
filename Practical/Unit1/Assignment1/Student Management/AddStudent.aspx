<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="AddStudent.aspx.cs" Inherits="Student_Management.AddStudent" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-lg-8">

            <div class="card shadow-lg">

                <div class="card-header bg-secondary text-white text-center">
                    <h2>Add New Student</h2>
                </div>

                <div class="card-body">

                    <div class="row">

                        <!-- Student Name -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Student Name</label>
                            <asp:TextBox ID="txtName" runat="server"
                                CssClass="form-control"
                                placeholder="Enter Student Name"></asp:TextBox>
                        </div>

                        <!-- Roll Number -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Roll Number</label>
                            <asp:TextBox ID="txtRoll" runat="server"
                                CssClass="form-control"
                                placeholder="Enter Roll Number"></asp:TextBox>
                        </div>

                        <!-- Email -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server"
                                CssClass="form-control"
                                TextMode="Email"
                                placeholder="Enter Email"></asp:TextBox>
                        </div>

                        <!-- Mobile -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Mobile Number</label>
                            <asp:TextBox ID="txtMobile" runat="server"
                                CssClass="form-control"
                                placeholder="Enter Mobile Number"></asp:TextBox>
                        </div>

                        <!-- Date of Birth -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Date of Birth</label>
                            <asp:TextBox ID="txtDOB" runat="server"
                                CssClass="form-control"
                                TextMode="Date"></asp:TextBox>
                        </div>

                        <!-- Semester -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Semester</label>

                            <asp:DropDownList ID="ddlSemester" runat="server"
                                CssClass="form-select">

                                <asp:ListItem>Select Semester</asp:ListItem>
                                <asp:ListItem>1</asp:ListItem>
                                <asp:ListItem>2</asp:ListItem>
                                <asp:ListItem>3</asp:ListItem>
                                <asp:ListItem>4</asp:ListItem>
                                <asp:ListItem>5</asp:ListItem>
                                <asp:ListItem>6</asp:ListItem>

                            </asp:DropDownList>

                        </div>

                        <!-- Gender -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label d-block">Gender</label>

                            <asp:RadioButton ID="rbMale" runat="server"
                                GroupName="Gender" Text=" Male" />

                            &nbsp;&nbsp;

                            <asp:RadioButton ID="rbFemale" runat="server"
                                GroupName="Gender" Text=" Female" />

                        </div>

                        <!-- Course -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Course</label>

                            <asp:DropDownList ID="ddlCourse"
                                runat="server"
                                CssClass="form-select">

                                <asp:ListItem>Select Course</asp:ListItem>
                                <asp:ListItem>BCA</asp:ListItem>
                                <asp:ListItem>BBA</asp:ListItem>
                                <asp:ListItem>B.Com</asp:ListItem>
                                <asp:ListItem>B.Sc</asp:ListItem>

                            </asp:DropDownList>

                        </div>

                        <!-- Address -->
                        <div class="col-12 mb-3">
                            <label class="form-label">Address</label>

                            <asp:TextBox ID="txtAddress"
                                runat="server"
                                CssClass="form-control"
                                TextMode="MultiLine"
                                Rows="3"
                                placeholder="Enter Address"></asp:TextBox>
                        </div>

                        <!-- Photo -->
                        <div class="col-12 mb-4">
                            <label class="form-label">Student Photo</label>

                            <asp:FileUpload ID="FileUpload1"
                                runat="server"
                                CssClass="form-control" />
                        </div>

                    </div>

                    <!-- Buttons -->
                    <div class="text-center d-grid gap-2">

                        <asp:Button ID="btnSave"
                            runat="server"
                            Text="Save Student"
                            CssClass="btn btn-success btn-lg me-2 w-100" />

                        <asp:Button ID="btnReset"
                            runat="server"
                            Text="Reset"
                            CssClass="btn btn-secondary btn-lg w-100 " />

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>
</asp:Content>
