<%@ Page Title="C Concepts" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Concepts.aspx.cs"
    Inherits="CMCQQuiz.Concepts" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container mt-4">

        <h1 class="text-center mb-4">
            C Programming Concepts
        </h1>

        <p class="text-center text-muted mb-5">
            Learn the important concepts of C programming before attempting
            the 100 MCQ quiz.
        </p>

        <div class="row g-4">

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>1. Introduction to C</h4>
                        <p>
                            Learn about the history of C, features of C,
                            compiler and basic structure of a C program.
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>2. Variables and Data Types</h4>
                        <p>
                            Learn about int, float, double, char,
                            constants and variables.
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>3. Operators</h4>
                        <p>
                            Arithmetic, relational, logical, assignment,
                            increment and decrement operators.
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>4. Input and Output</h4>
                        <p>
                            Learn printf(), scanf() and different
                            format specifiers.
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>5. Conditional Statements</h4>
                        <p>
                            Learn if, if-else, nested if and
                            switch-case statements.
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>6. Loops</h4>
                        <p>
                            Learn for, while, do-while,
                            break and continue.
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>7. Arrays</h4>
                        <p>
                            Learn one-dimensional and
                            multidimensional arrays.
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>8. Strings</h4>
                        <p>
                            Learn character arrays and functions such as
                            strlen(), strcpy(), strcmp() and strcat().
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>9. Functions</h4>
                        <p>
                            Learn function declaration, definition,
                            parameters, return values and recursion.
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>10. Pointers</h4>
                        <p>
                            Learn addresses, pointers, dereferencing
                            and pointer arithmetic.
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>11. Structures and Unions</h4>
                        <p>
                            Learn user-defined data types and the
                            difference between structures and unions.
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <h4>12. File Handling</h4>
                        <p>
                            Learn fopen(), fclose(), fprintf(),
                            fscanf(), fgetc() and fputc().
                        </p>
                    </div>
                </div>
            </div>

        </div>

        <div class="text-center mt-5 mb-4">
            <a href="Quiz.aspx" class="btn btn-primary btn-lg">
                Start 100 MCQ Quiz
            </a>
        </div>

    </div>

</asp:Content>