<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Student.aspx.cs" Inherits="Student_Management.Student" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>



<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="container mt-4">

    <!-- Page Heading -->
    <div class="text-center mb-4">
        <h2 class="text-primary">View Students</h2>
        <p class="text-muted">List of all students</p>
    </div>

    <!-- Search Box -->
    <div class="row mb-3">
        <div class="col-md-4">
            <input type="text" class="form-control" placeholder="Search Student...">
        </div>

        <div class="col-md-2">
            <button class="btn btn-primary w-100">Search</button>
        </div>
    </div>

    <!-- Student Table -->
    <div class="table-responsive">

        <table class="table table-bordered table-hover table-striped">

            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Roll No</th>
                    <th>Gender</th>
                    <th>Semester</th>
                    <th>Email</th>
                    <th>Mobile</th>
                </tr>
            </thead>

            <tbody>

                <tr>
                    <td>1</td>
                    <td>Bhakti Tukadiya</td>
                    <td>101</td>
                    <td>Female</td>
                    <td>5</td>
                    <td>bhakti@example.com</td>
                    <td>9876543210</td>
                </tr>

                <tr>
                    <td>2</td>
                    <td>Rahul Patel</td>
                    <td>102</td>
                    <td>Male</td>
                    <td>4</td>
                    <td>rahul@example.com</td>
                    <td>9876501234</td>
                </tr>

                <tr>
                    <td>3</td>
                    <td>Priya Shah</td>
                    <td>103</td>
                    <td>Female</td>
                    <td>6</td>
                    <td>priya@example.com</td>
                    <td>9876512345</td>
                </tr>

                <tr>
                    <td>4</td>
                    <td>Amit Kumar</td>
                    <td>104</td>
                    <td>Male</td>
                    <td>3</td>
                    <td>amit@example.com</td>
                    <td>9876523456</td>
                </tr>

            </tbody>

        </table>

    </div>

</div>

</asp:Content>
