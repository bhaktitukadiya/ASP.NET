using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace CMCQQuiz
{
    public partial class Quiz : System.Web.UI.Page
    {
        [Serializable]
        public class Question
        {
            public string Text { get; set; }
            public string[] Options { get; set; }
            public int Answer { get; set; }

            public Question(string text, string[] options, int answer)
            {
                Text = text;
                Options = options;
                Answer = answer;
            }
        }

        private List<Question> Questions
        {
            get
            {
                if (Session["Questions"] == null)
                    Session["Questions"] = CreateQuestions();
                return (List<Question>)Session["Questions"];
            }
        }

        private int CurrentIndex
        {
            get { return Session["CurrentIndex"] == null ? 0 : (int)Session["CurrentIndex"]; }
            set { Session["CurrentIndex"] = value; }
        }

        private int Score
        {
            get { return Session["Score"] == null ? 0 : (int)Session["Score"]; }
            set { Session["Score"] = value; }
        }

        private List<int> SelectedAnswers
        {
            get
            {
                if (Session["SelectedAnswers"] == null)
                    Session["SelectedAnswers"] = new List<int>();
                return (List<int>)Session["SelectedAnswers"];
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Session["Questions"] = CreateQuestions();
                Session["CurrentIndex"] = 0;
                Session["Score"] = 0;
                Session["SelectedAnswers"] = new List<int>();
                ShowQuestion();
            }
        }

        private List<Question> CreateQuestions()
        {
            List<Question> q = new List<Question>();
            q.Add(new Question("Who developed the C programming language?", new string[] { "Dennis Ritchie", "James Gosling", "Bjarne Stroustrup", "Guido van Rossum" }, 0));
            q.Add(new Question("C was developed at which organization?", new string[] { "Bell Labs", "Microsoft", "IBM", "Apple" }, 0));
            q.Add(new Question("Which is the usual extension of a C source file?", new string[] { ".cpp", ".java", ".c", ".py" }, 2));
            q.Add(new Question("Which function is the entry point of a C program?", new string[] { "start()", "main()", "begin()", "run()" }, 1));
            q.Add(new Question("Which symbol terminates most C statements?", new string[] { ":", ";", "!", "." }, 1));
            q.Add(new Question("Which is a valid C identifier?", new string[] { "2value", "total_marks", "total-marks", "float" }, 1));
            q.Add(new Question("Which keyword is used to declare an integer variable?", new string[] { "integer", "int", "number", "decimal" }, 1));
            q.Add(new Question("Which type stores a single character?", new string[] { "string", "char", "text", "character" }, 1));
            q.Add(new Question("Which type generally provides double precision floating-point values?", new string[] { "float", "char", "double", "short" }, 2));
            q.Add(new Question("Which keyword represents a constant variable declaration?", new string[] { "fixed", "const", "constant", "final" }, 1));
            q.Add(new Question("Which is not a basic C data type?", new string[] { "int", "char", "float", "string" }, 3));
            q.Add(new Question("Which format specifier is commonly used for int in printf()?", new string[] { "%f", "%c", "%d", "%s" }, 2));
            q.Add(new Question("Which format specifier is used for a char?", new string[] { "%c", "%d", "%f", "%x" }, 0));
            q.Add(new Question("Which format specifier is used for a string?", new string[] { "%c", "%s", "%d", "%p" }, 1));
            q.Add(new Question("Which operator assigns a value?", new string[] { "==", "=", "!=", "<=" }, 1));
            q.Add(new Question("What is the result of 10 % 3?", new string[] { "0", "1", "2", "3" }, 1));
            q.Add(new Question("Which operator performs multiplication?", new string[] { "x", "*", "%", "^" }, 1));
            q.Add(new Question("Which operator checks equality?", new string[] { "=", "==", "===", "!=" }, 1));
            q.Add(new Question("Which operator means logical AND?", new string[] { "&", "&&", "||", "and" }, 1));
            q.Add(new Question("Which operator means logical OR?", new string[] { "|", "&&", "||", "or" }, 2));
            q.Add(new Question("Which operator increments a value by one?", new string[] { "--", "++", "+=", "**" }, 1));
            q.Add(new Question("Which operator gives the address of a variable?", new string[] { "*", "&", "#", "@" }, 1));
            q.Add(new Question("Which operator dereferences a pointer?", new string[] { "&", "*", "%", "->" }, 1));
            q.Add(new Question("Which is the conditional operator?", new string[] { "::", "??", "?:", "=>" }, 2));
            q.Add(new Question("What is the result of 5 + 2 * 3?", new string[] { "21", "11", "15", "10" }, 1));
            q.Add(new Question("Which function prints formatted output?", new string[] { "scanf()", "printf()", "print()", "write()" }, 1));
            q.Add(new Question("Which function reads formatted input?", new string[] { "input()", "read()", "scanf()", "get()" }, 2));
            q.Add(new Question("Which header is required for printf() and scanf()?", new string[] { "stdlib.h", "string.h", "stdio.h", "math.h" }, 2));
            q.Add(new Question("Which escape sequence creates a new line?", new string[] { "\\t", "\\n", "\\r", "\\b" }, 1));
            q.Add(new Question("Which escape sequence creates a horizontal tab?", new string[] { "\\n", "\\t", "\\a", "\\0" }, 1));
            q.Add(new Question("Which statement is used for a simple decision?", new string[] { "if", "for", "goto", "typedef" }, 0));
            q.Add(new Question("Which statement provides an alternative branch?", new string[] { "else", "case", "default", "continue" }, 0));
            q.Add(new Question("Which statement is suitable for multiple fixed choices?", new string[] { "switch", "while", "if only", "typedef" }, 0));
            q.Add(new Question("Which keyword starts a switch option?", new string[] { "option", "case", "choice", "when" }, 1));
            q.Add(new Question("Which keyword handles no matching switch case?", new string[] { "else", "otherwise", "default", "none" }, 2));
            q.Add(new Question("Which keyword exits a switch case or loop?", new string[] { "stop", "exit", "break", "returnonly" }, 2));
            q.Add(new Question("Which keyword skips the current loop iteration?", new string[] { "skip", "continue", "next", "pass" }, 1));
            q.Add(new Question("What happens if break is used in a loop?", new string[] { "Loop ends", "Loop restarts", "Program ends always", "Nothing" }, 0));
            q.Add(new Question("Which loop checks its condition before the first iteration?", new string[] { "do-while", "while", "both while and for", "none" }, 2));
            q.Add(new Question("Which loop executes its body at least once?", new string[] { "for", "while", "do-while", "if" }, 2));
            q.Add(new Question("Which loop is commonly used when the number of iterations is known?", new string[] { "for", "switch", "if", "goto" }, 0));
            q.Add(new Question("What is the index of the first element of a C array?", new string[] { "0", "1", "-1", "Depends on array" }, 0));
            q.Add(new Question("How many elements are in int a[5]?", new string[] { "4", "5", "6", "Depends" }, 1));
            q.Add(new Question("Which declaration creates an integer array of 10 elements?", new string[] { "int a(10);", "array int a[10];", "int a[10];", "int[10] a;" }, 2));
            q.Add(new Question("What is the last valid index of int a[10]?", new string[] { "10", "9", "11", "0" }, 1));
            q.Add(new Question("A two-dimensional array is commonly used to represent a?", new string[] { "String only", "Matrix/table", "Pointer only", "Function" }, 1));
            q.Add(new Question("Which header contains common string functions?", new string[] { "stdio.h", "string.h", "stdlib.h", "ctype.h" }, 1));
            q.Add(new Question("Which function finds string length?", new string[] { "strsize()", "strlen()", "length()", "size()" }, 1));
            q.Add(new Question("Which function copies one string to another?", new string[] { "strcopy()", "strcpy()", "copystr()", "strcp()" }, 1));
            q.Add(new Question("Which function compares two strings?", new string[] { "strcmp()", "compare()", "strcompare()", "cmpstr()" }, 0));
            q.Add(new Question("Which function concatenates strings?", new string[] { "strjoin()", "strcat()", "concat()", "joinstr()" }, 1));
            q.Add(new Question("A C string ends with which character?", new string[] { "space", "newline", "null character", "EOF" }, 2));
            q.Add(new Question("Which function declares a user-defined reusable block of code?", new string[] { "function", "method", "No keyword is required", "def" }, 2));
            q.Add(new Question("Which keyword returns a value from a function?", new string[] { "send", "return", "back", "yield" }, 1));
            q.Add(new Question("A function prototype tells the compiler about the function's?", new string[] { "Color", "Name, return type and parameters", "File size", "Memory address only" }, 1));
            q.Add(new Question("What is recursion?", new string[] { "Repeating a function call from itself", "Using arrays", "Using pointers", "Calling main only" }, 0));
            q.Add(new Question("Which storage class has local block scope by default?", new string[] { "auto", "extern", "static global", "register global" }, 0));
            q.Add(new Question("Which keyword can preserve a local variable's value between function calls?", new string[] { "keep", "static", "persistent", "save" }, 1));
            q.Add(new Question("Which keyword refers to a variable defined elsewhere?", new string[] { "extern", "outside", "global", "shared" }, 0));
            q.Add(new Question("What does a pointer store?", new string[] { "Only characters", "Memory address", "Always an integer value", "File name" }, 1));
            q.Add(new Question("Which declaration declares a pointer to int?", new string[] { "int p*;", "int *p;", "pointer int p;", "*int p;" }, 1));
            q.Add(new Question("If p is an int pointer, *p means?", new string[] { "Address of p", "Value at the pointed address", "Size of p", "Pointer type" }, 1));
            q.Add(new Question("If p is a pointer, &p gives?", new string[] { "Value pointed to", "Address of p", "Integer value", "Null" }, 1));
            q.Add(new Question("What is a NULL pointer?", new string[] { "Pointer to zero value object", "Pointer that points to no valid object", "Pointer to first array element", "Pointer to a function" }, 1));
            q.Add(new Question("Which operator accesses a structure member through a pointer?", new string[] { ".", "->", "::", "*." }, 1));
            q.Add(new Question("Which operator accesses a normal structure member?", new string[] { "->", ".", "::", "#" }, 1));
            q.Add(new Question("Which keyword defines a structure?", new string[] { "record", "struct", "structure", "type" }, 1));
            q.Add(new Question("Which keyword creates a type alias?", new string[] { "alias", "typedef", "type", "define" }, 1));
            q.Add(new Question("In a union, members generally share the same?", new string[] { "Name", "Memory location", "Function", "File" }, 1));
            q.Add(new Question("In a structure, each member generally has its own?", new string[] { "Separate storage", "Same storage", "Function", "Pointer only" }, 0));
            q.Add(new Question("Which library function allocates dynamic memory?", new string[] { "alloc()", "malloc()", "new()", "create()" }, 1));
            q.Add(new Question("Which function releases dynamically allocated memory?", new string[] { "delete()", "free()", "release()", "remove()" }, 1));
            q.Add(new Question("Which header is commonly used for malloc() and free()?", new string[] { "stdio.h", "stdlib.h", "string.h", "memory.h" }, 1));
            q.Add(new Question("Which function opens a file?", new string[] { "openfile()", "fopen()", "fileopen()", "open()" }, 1));
            q.Add(new Question("Which function closes a file?", new string[] { "close()", "fclose()", "endfile()", "stopfile()" }, 1));
            q.Add(new Question("Which mode opens a file for reading?", new string[] { "w", "a", "r", "rw" }, 2));
            q.Add(new Question("Which mode opens a file for writing and may overwrite existing contents?", new string[] { "r", "w", "a", "read" }, 1));
            q.Add(new Question("Which mode opens a file for appending?", new string[] { "a", "r", "w", "e" }, 0));
            q.Add(new Question("Which function writes formatted data to a file?", new string[] { "fprintf()", "fwriteprint()", "fileprintf()", "printf_file()" }, 0));
            q.Add(new Question("Which function reads formatted data from a file?", new string[] { "fscanf()", "freadline()", "scanfile()", "fileinput()" }, 0));
            q.Add(new Question("Which function reads one character from a file?", new string[] { "fgetc()", "getcharfile()", "readchar()", "getcfile()" }, 0));
            q.Add(new Question("Which function writes one character to a file?", new string[] { "fputc()", "putcharfile()", "writechar()", "charput()" }, 0));
            q.Add(new Question("Which preprocessor directive includes a header file?", new string[] { "#include", "#header", "#import", "#using" }, 0));
            q.Add(new Question("Which symbol starts a preprocessor directive?", new string[] { "@", "#", "$", "%" }, 1));
            q.Add(new Question("Which directive is used to define a macro?", new string[] { "#macro", "#define", "#const", "#set" }, 1));
            q.Add(new Question("Which comment style is valid for a single line in modern C?", new string[] { "// comment", "<!-- comment -->", "** comment", "## comment" }, 0));
            q.Add(new Question("Which comment style can span multiple lines?", new string[] { "//...//", "/*...*/", "<!--...-->", "#...#" }, 1));
            q.Add(new Question("Which keyword prevents a variable from being modified through its declared name?", new string[] { "const", "fixed", "immutable", "readonly" }, 0));
            q.Add(new Question("What does sizeof return?", new string[] { "Memory size in bytes", "Address", "Data type name", "Value only" }, 0));
            q.Add(new Question("Which operator has higher precedence: * or +?", new string[] { "+", "*", "Same", "Depends" }, 1));
            q.Add(new Question("What is the result of 10 / 3 using integer operands?", new string[] { "3", "3.33", "4", "1" }, 0));
            q.Add(new Question("What is the value of 7 > 3?", new string[] { "0", "1", "7", "3" }, 1));
            q.Add(new Question("What is the value of 5 == 6?", new string[] { "1", "0", "5", "6" }, 1));
            q.Add(new Question("Which statement can transfer control directly to a labeled statement?", new string[] { "goto", "jump", "breakto", "switch" }, 0));
            q.Add(new Question("Which keyword is used to define an enumeration?", new string[] { "enum", "enumerate", "list", "choice" }, 0));
            q.Add(new Question("Which function converts a string to an integer?", new string[] { "atoi()", "strint()", "toint()", "integer()" }, 0));
            q.Add(new Question("Which header commonly declares atoi()?", new string[] { "stdlib.h", "stdio.h", "string.h", "math.h" }, 0));
            q.Add(new Question("Which function calculates square root?", new string[] { "sqrt()", "square()", "root()", "sqroot()" }, 0));
            q.Add(new Question("Which header is commonly used for sqrt()?", new string[] { "math.h", "stdio.h", "stdlib.h", "string.h" }, 0));
            q.Add(new Question("What is the default return type of main in standard modern C?", new string[] { "void", "int", "char", "float" }, 1));
            return q;
        }

        private void ShowQuestion()
        {
            var q = Questions[CurrentIndex];
            lblQuestionNo.Text = "Question " + (CurrentIndex + 1) + " of " + Questions.Count;
            lblQuestion.Text = q.Text;

            rblOptions.Items.Clear();
            for (int i = 0; i < q.Options.Length; i++)
                rblOptions.Items.Add(new ListItem(q.Options[i], i.ToString()));

            if (SelectedAnswers.Count > CurrentIndex && SelectedAnswers[CurrentIndex] >= 0)
                rblOptions.SelectedValue = SelectedAnswers[CurrentIndex].ToString();

            btnPrevious.Enabled = CurrentIndex > 0;
            btnNext.Text = CurrentIndex == Questions.Count - 1 ? "Finish Quiz" : "Next →";
            pnlProgress.Style["width"] = ((CurrentIndex + 1) * 100 / Questions.Count) + "%";
            lblMessage.Text = "";
        }

        private void SaveCurrentAnswer()
        {
            int answer = -1;
            if (rblOptions.SelectedIndex >= 0)
                answer = rblOptions.SelectedIndex;

            while (SelectedAnswers.Count <= CurrentIndex)
                SelectedAnswers.Add(-1);

            int old = SelectedAnswers[CurrentIndex];
            if (old == -1 && answer == Questions[CurrentIndex].Answer)
                Score++;
            else if (old == Questions[CurrentIndex].Answer && answer != old)
                Score--;

            SelectedAnswers[CurrentIndex] = answer;
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();

            if (CurrentIndex < Questions.Count - 1)
            {
                CurrentIndex++;
                ShowQuestion();
            }
            else
            {
                Response.Redirect("Result.aspx");
            }
        }

        protected void btnPrevious_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();
            if (CurrentIndex > 0)
            {
                CurrentIndex--;
                ShowQuestion();
            }
        }
    }
}
