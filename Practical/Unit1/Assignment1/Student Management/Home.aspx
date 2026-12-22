<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Student_Management.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <!-- Hero Section -->
<div class="container mt-5">

    <div class="hero p-5 shadow-lg">

        <div class="row align-items-center">

            <!-- Left Side -->
            <div class="col-lg-6 text-white">

                <h1 class="display-4 fw-bold">
                    Student Management System
                </h1>

                <p class="lead mt-3">
                    Manage student records quickly and efficiently.
                    Add, Update, Search and Delete student information
                    in one place.
                </p>

                <a href="AddStudent.aspx"
                   class="btn btn-warning btn-lg me-2">
                    <i class="bi bi-person-plus-fill"></i>
                    Add Student
                </a>

                <a href="Student.aspx"
                   class="btn btn-light btn-lg">
                    <i class="bi bi-people-fill"></i>
                    View Students
                </a>

            </div>

            <!-- Right Side -->
            <div class="col-lg-6 text-center">

                      <!-- Write the image code here -->
                        <img src="https://cdn-icons-png.flaticon.com/512/3135/3135755.png"
                                 class="img-fluid"
                                 style="max-height:350px;" />

            </div>

        </div>

    </div>



    <!-- Statistics -->
   <!-- Statistics Section -->
<div class="row mt-5">

    <div class="col-md-3 mb-4">

        <div class="card stat-card shadow-lg text-center p-4">

            <i class="bi bi-people-fill display-4 text-primary"></i>

            <h2 class="mt-3 fw-bold">250+</h2>

            <p class="text-muted">
                Total Students
            </p>

        </div>

    </div>

    <div class="col-md-3 mb-4">

        <div class="card stat-card shadow-lg text-center p-4">

            <i class="bi bi-book-fill display-4 text-success"></i>

            <h2 class="mt-3 fw-bold">10</h2>

            <p class="text-muted">
                Courses
            </p>

        </div>

    </div>

    <div class="col-md-3 mb-4">

        <div class="card stat-card shadow-lg text-center p-4">

            <i class="bi bi-mortarboard-fill display-4 text-warning"></i>

            <h2 class="mt-3 fw-bold">6</h2>

            <p class="text-muted">
                Semesters
            </p>

        </div>

    </div>

    <div class="col-md-3 mb-4">

        <div class="card stat-card shadow-lg text-center p-4">

            <i class="bi bi-shield-check display-4"
               style="color:#e83e8c;"></i>

            <h2 class="mt-3 fw-bold">100%</h2>

            <p class="text-muted">
                Secure Data
            </p>

        </div>

    </div>

</div>

   <!-- Student Services -->
<div class="mt-5">

    <div class="text-center mb-5">

        <h2 class="fw-bold">Student Services</h2>

        <p class="text-muted">
            Manage all student operations from one place.
        </p>

    </div>

    <div class="row g-4">

        <!-- Add Student -->
        <div class="col-lg-4 col-md-6">

            <div class="card service-card shadow-lg h-100">

                <div class="card-body text-center">

                    <i class="bi bi-person-plus-fill service-icon"></i>

                    <h4 class="mt-3">Add Student</h4>

                    <p class="text-muted">
                        Register new students into the system.
                    </p>

                    <a href="AddStudent.aspx"
                        class="btn btn-success px-4">
                        Open
                    </a>

                </div>

            </div>

        </div>

        <!-- View Students -->
        <div class="col-lg-4 col-md-6">

            <div class="card service-card shadow-lg h-100">

                <div class="card-body text-center">

                    <i class="bi bi-people-fill service-icon"></i>

                    <h4 class="mt-3">View Students</h4>

                    <p class="text-muted">
                        Display all student records.
                    </p>

                    <a href="Student.aspx"
                        class="btn btn-primary px-4">
                        Open
                    </a>

                </div>

            </div>

        </div>

        <!-- Update Student -->
        <div class="col-lg-4 col-md-6">

            <div class="card service-card shadow-lg h-100">

                <div class="card-body text-center">

                    <i class="bi bi-pencil-square service-icon"></i>

                    <h4 class="mt-3">Update Student</h4>

                    <p class="text-muted">
                        Edit and update student information.
                    </p>

                    <a href="UpdateStudent.aspx"
                        class="btn btn-warning text-white px-4">
                        Open
                    </a>

                </div>

            </div>

        </div>

        <!-- Delete Student -->
        <div class="col-lg-4 col-md-6">

            <div class="card service-card shadow-lg h-100">

                <div class="card-body text-center">

                    <i class="bi bi-trash-fill service-icon"></i>

                    <h4 class="mt-3">Delete Student</h4>

                    <p class="text-muted">
                        Remove unwanted student records.
                    </p>

                    <a href="DeleteStudent.aspx"
                        class="btn btn-danger px-4">
                        Open
                    </a>

                </div>

            </div>

        </div>

        <!-- Search Student -->
        <div class="col-lg-4 col-md-6">

            <div class="card service-card shadow-lg h-100">

                <div class="card-body text-center">

                    <i class="bi bi-search service-icon"></i>

                    <h4 class="mt-3">Search Student</h4>

                    <p class="text-muted">
                        Find students by ID or name.
                    </p>

                    <a href="SearchStudent.aspx"
                        class="btn btn-info text-white px-4">
                        Open
                    </a>

                </div>

            </div>

        </div>

        <!-- Reports -->
        <div class="col-lg-4 col-md-6">

            <div class="card service-card shadow-lg h-100">

                <div class="card-body text-center">

                    <i class="bi bi-bar-chart-fill service-icon"></i>

                    <h4 class="mt-3">Reports</h4>

                    <p class="text-muted">
                        Generate and print reports.
                    </p>

                    <a href="#"
                        class="btn px-4 text-white"
                        style="background:#593196;">
                        Open
                    </a>

                </div>

            </div>

        </div>

    </div>

</div>
    <!-- About Section -->
    <div class="card shadow mt-4">
        <div class="card-body">
            <h2>About Student Management System</h2>
            <p>
                This Student Management System is developed using
                <strong>ASP.NET Web Forms</strong>,
                <strong>C#</strong>,
                <strong>SQL Server</strong>, and
                <strong>Bootstrap 5</strong>.
                It allows users to add, update, delete, search,
                and manage student records in an efficient way.
            </p>
        </div>
    </div>

</div>

</asp:Content>
