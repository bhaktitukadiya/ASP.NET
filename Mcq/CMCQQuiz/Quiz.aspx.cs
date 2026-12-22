using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CMCQQuiz
{
    public partial class Quiz : System.Web.UI.Page
    {
        // --------------------------------------------------
        // QUESTION CLASS
        // --------------------------------------------------

        [Serializable]

        public class Question
        {
            public string QuestionText;
            public string[] Options;
            public int CorrectAnswer;

            public Question(string questionText,
                            string[] options,
                            int correctAnswer)
            {
                QuestionText = questionText;
                Options = options;
                CorrectAnswer = correctAnswer;
            }
        }


        // --------------------------------------------------
        // QUESTION BANK
        // --------------------------------------------------

        List<Question> questions = new List<Question>
        {
            new Question(
                "Who developed the C programming language?",
                new string[]
                {
                    "Dennis Ritchie",
                    "James Gosling",
                    "Bjarne Stroustrup",
                    "Guido van Rossum"
                },
                0
            ),

            new Question(
                "Which symbol is used to terminate a statement in C?",
                new string[]
                {
                    ":",
                    ";",
                    ".",
                    ","
                },
                1
            ),

            new Question(
                "Which data type is used to store a single character?",
                new string[]
                {
                    "int",
                    "float",
                    "char",
                    "string"
                },
                2
            ),

            new Question(
                "Which function is the starting point of a C program?",
                new string[]
                {
                    "start()",
                    "main()",
                    "begin()",
                    "run()"
                },
                1
            ),

            new Question(
                "Which operator is used to get the address of a variable?",
                new string[]
                {
                    "*",
                    "&",
                    "#",
                    "@"
                },
                1
            ),
            // --------------------------------------------------
// Q6 - Q15 : C BASICS, VARIABLES AND DATA TYPES
// --------------------------------------------------

new Question(
    "Which header file is required for printf() and scanf()?",
    new string[]
    {
        "conio.h",
        "stdio.h",
        "stdlib.h",
        "string.h"
    },
    1
),

new Question(
    "Which extension is normally used for a C source file?",
    new string[]
    {
        ".cpp",
        ".java",
        ".c",
        ".cs"
    },
    2
),

new Question(
    "Which keyword is used to declare an integer variable?",
    new string[]
    {
        "integer",
        "int",
        "number",
        "integerType"
    },
    1
),

new Question(
    "Which of the following is a valid C variable name?",
    new string[]
    {
        "2value",
        "my-value",
        "my_value",
        "float"
    },
    2
),

new Question(
    "Which keyword is used to declare a constant variable?",
    new string[]
    {
        "constant",
        "const",
        "fixed",
        "static"
    },
    1
),

new Question(
    "Which data type is commonly used to store decimal numbers?",
    new string[]
    {
        "int",
        "char",
        "float",
        "void"
    },
    2
),

new Question(
    "Which data type is used to represent no value?",
    new string[]
    {
        "null",
        "empty",
        "void",
        "none"
    },
    2
),

new Question(
    "Which format specifier is used for an integer with printf()?",
    new string[]
    {
        "%f",
        "%c",
        "%d",
        "%s"
    },
    2
),

new Question(
    "Which format specifier is used for a character?",
    new string[]
    {
        "%c",
        "%d",
        "%f",
        "%s"
    },
    0
),

new Question(
    "Which format specifier is used for a string?",
    new string[]
    {
        "%d",
        "%c",
        "%f",
        "%s"
    },
    3
),

// --------------------------------------------------
// Q16 - Q25 : OPERATORS
// --------------------------------------------------

new Question(
    "Which operator is used for addition in C?",
    new string[]
    {
        "+",
        "-",
        "*",
        "/"
    },
    0
),

new Question(
    "Which operator is used for multiplication?",
    new string[]
    {
        "x",
        "*",
        "%",
        "#"
    },
    1
),

new Question(
    "Which operator gives the remainder of a division?",
    new string[]
    {
        "/",
        "//",
        "%",
        "rem"
    },
    2
),

new Question(
    "What is the result of 10 % 3?",
    new string[]
    {
        "1",
        "2",
        "3",
        "0"
    },
    0
),

new Question(
    "Which operator is used to compare two values for equality?",
    new string[]
    {
        "=",
        "==",
        "!=",
        "==="
    },
    1
),

new Question(
    "Which operator means 'not equal to'?",
    new string[]
    {
        "<>",
        "!=",
        "not",
        "~="
    },
    1
),

new Question(
    "Which operator represents logical AND?",
    new string[]
    {
        "&",
        "&&",
        "||",
        "!"
    },
    1
),

new Question(
    "Which operator represents logical OR?",
    new string[]
    {
        "|",
        "&&",
        "||",
        "!"
    },
    2
),

new Question(
    "Which operator represents logical NOT?",
    new string[]
    {
        "!",
        "not",
        "~",
        "?"
    },
    0
),

new Question(
    "What is the value of x after int x = 5; x++; ?",
    new string[]
    {
        "4",
        "5",
        "6",
        "7"
    },
    2
),

// --------------------------------------------------
// Q26 - Q35 : INPUT AND OUTPUT
// --------------------------------------------------

new Question(
    "Which function is used to read formatted input in C?",
    new string[]
    {
        "printf()",
        "scanf()",
        "input()",
        "read()"
    },
    1
),

new Question(
    "Which function is used to display formatted output?",
    new string[]
    {
        "scanf()",
        "display()",
        "printf()",
        "output()"
    },
    2
),

new Question(
    "Which function reads a single character from the keyboard?",
    new string[]
    {
        "getchar()",
        "getcharc()",
        "readchar()",
        "inputchar()"
    },
    0
),

new Question(
    "Which function displays a single character?",
    new string[]
    {
        "putchar()",
        "putcharc()",
        "printchar()",
        "displaychar()"
    },
    0
),

new Question(
    "Which escape sequence represents a new line?",
    new string[]
    {
        "\\t",
        "\\n",
        "\\b",
        "\\r"
    },
    1
),

new Question(
    "Which escape sequence represents a tab?",
    new string[]
    {
        "\\n",
        "\\t",
        "\\a",
        "\\b"
    },
    1
),

new Question(
    "What does \\\" represent?",
    new string[]
    {
        "Single quote",
        "Double quote",
        "Backslash",
        "New line"
    },
    1
),

new Question(
    "Which function can be used to read a string with spaces?",
    new string[]
    {
        "fgets()",
        "printf()",
        "putchar()",
        "strlen()"
    },
    0
),

new Question(
    "What does scanf() return?",
    new string[]
    {
        "The entered string",
        "Number of input items successfully matched",
        "Always 0",
        "Memory address"
    },
    1
),

new Question(
    "Which header file contains getchar()?",
    new string[]
    {
        "stdio.h",
        "string.h",
        "math.h",
        "ctype.h"
    },
    0
),

// --------------------------------------------------
// Q36 - Q45 : CONDITIONAL STATEMENTS
// --------------------------------------------------

new Question(
    "Which statement is used to make a decision in C?",
    new string[]
    {
        "if",
        "for",
        "goto",
        "typedef"
    },
    0
),

new Question(
    "Which statement provides an alternative when an if condition is false?",
    new string[]
    {
        "else",
        "otherwise",
        "alternative",
        "default"
    },
    0
),

new Question(
    "Which statement is used to test multiple conditions?",
    new string[]
    {
        "if-else if",
        "for",
        "while",
        "goto"
    },
    0
),

new Question(
    "Which statement is useful for selecting one option from many fixed values?",
    new string[]
    {
        "if",
        "switch",
        "while",
        "continue"
    },
    1
),

new Question(
    "Which keyword is used inside a switch statement for a matching case?",
    new string[]
    {
        "option",
        "case",
        "match",
        "select"
    },
    1
),

new Question(
    "Which keyword is used when no switch case matches?",
    new string[]
    {
        "else",
        "default",
        "otherwise",
        "none"
    },
    1
),

new Question(
    "Which keyword is commonly used to exit a switch case?",
    new string[]
    {
        "stop",
        "exit",
        "break",
        "end"
    },
    2
),

new Question(
    "What is the result of if(0) in C?",
    new string[]
    {
        "Condition is true",
        "Condition is false",
        "Compilation error",
        "Program stops"
    },
    1
),

new Question(
    "In C, which value is considered true in a condition?",
    new string[]
    {
        "Only 0",
        "Only 1",
        "Any non-zero value",
        "Only -1"
    },
    2
),

new Question(
    "Which operator is called the conditional or ternary operator?",
    new string[]
    {
        "::",
        "??",
        "?:",
        "=>"
    },
    2
),

// --------------------------------------------------
// Q46 - Q55 : LOOPS
// --------------------------------------------------

new Question(
    "Which loop is commonly used when the number of iterations is known?",
    new string[]
    {
        "for",
        "switch",
        "if",
        "goto"
    },
    0
),

new Question(
    "Which loop checks its condition before executing the body?",
    new string[]
    {
        "do-while only",
        "while",
        "switch",
        "goto"
    },
    1
),

new Question(
    "Which loop executes its body at least once?",
    new string[]
    {
        "for",
        "while",
        "do-while",
        "switch"
    },
    2
),

new Question(
    "Which keyword immediately terminates a loop?",
    new string[]
    {
        "stop",
        "break",
        "exitloop",
        "terminate"
    },
    1
),

new Question(
    "Which keyword skips the remaining statements of the current iteration?",
    new string[]
    {
        "skip",
        "continue",
        "pass",
        "next"
    },
    1
),

new Question(
    "What is the output of for(i=0; i<3; i++) printf(\"%d\",i);?",
    new string[]
    {
        "123",
        "012",
        "0123",
        "321"
    },
    1
),

new Question(
    "How many times does while(1) execute if there is no break?",
    new string[]
    {
        "0",
        "1",
        "Infinite times",
        "10"
    },
    2
),

new Question(
    "Which part of a for loop is executed after each iteration?",
    new string[]
    {
        "Initialization",
        "Condition",
        "Increment/decrement expression",
        "Declaration"
    },
    2
),

new Question(
    "Which loop can have all three expressions omitted?",
    new string[]
    {
        "for",
        "while",
        "do-while",
        "switch"
    },
    0
),

new Question(
    "What does the statement continue; do inside a loop?",
    new string[]
    {
        "Terminates the program",
        "Terminates the loop",
        "Skips to the next iteration",
        "Restarts the program"
    },
    2
),

// --------------------------------------------------
// Q56 - Q65 : ARRAYS
// --------------------------------------------------

new Question(
    "An array stores elements of what type?",
    new string[]
    {
        "Different unrelated types only",
        "Same data type",
        "Functions only",
        "Pointers only"
    },
    1
),

new Question(
    "What is the first index of an array in C?",
    new string[]
    {
        "0",
        "1",
        "-1",
        "Depends on the compiler"
    },
    0
),

new Question(
    "How do you declare an integer array of 5 elements?",
    new string[]
    {
        "int a;",
        "int a[5];",
        "array int a[5];",
        "int[5] a;"
    },
    1
),

new Question(
    "For int a[5], what is the last valid index?",
    new string[]
    {
        "5",
        "4",
        "3",
        "6"
    },
    1
),

new Question(
    "Which expression accesses the third element of array a?",
    new string[]
    {
        "a[3]",
        "a[2]",
        "a(3)",
        "a{2}"
    },
    1
),

new Question(
    "What is the size of int a[10] in terms of elements?",
    new string[]
    {
        "9",
        "10",
        "11",
        "Depends on the value"
    },
    1
),

new Question(
    "Which type of array has rows and columns?",
    new string[]
    {
        "One-dimensional array",
        "Two-dimensional array",
        "Character array",
        "Pointer array"
    },
    1
),

new Question(
    "Which declaration creates a 3x3 integer matrix?",
    new string[]
    {
        "int a[3];",
        "int a[3][3];",
        "int a(3,3);",
        "matrix a[3][3];"
    },
    1
),

new Question(
    "What is the index of the first element in int a[10]?",
    new string[]
    {
        "0",
        "1",
        "10",
        "-1"
    },
    0
),

new Question(
    "What happens if an array is accessed outside its valid bounds?",
    new string[]
    {
        "It is always automatically corrected",
        "It may cause undefined behavior",
        "The compiler always fixes it",
        "The array expands automatically"
    },
    1
),

// --------------------------------------------------
// Q66 - Q75 : STRINGS
// --------------------------------------------------

new Question(
    "In C, a string is stored as an array of what?",
    new string[]
    {
        "integers",
        "characters",
        "floats",
        "structures"
    },
    1
),

new Question(
    "Which character marks the end of a C string?",
    new string[]
    {
        "\\n",
        "\\0",
        "\\t",
        "\\b"
    },
    1
),

new Question(
    "Which header file contains string functions?",
    new string[]
    {
        "stdio.h",
        "stdlib.h",
        "string.h",
        "math.h"
    },
    2
),

new Question(
    "Which function finds the length of a string?",
    new string[]
    {
        "strlength()",
        "strlen()",
        "length()",
        "size()"
    },
    1
),

new Question(
    "Which function copies one string into another?",
    new string[]
    {
        "strcopy()",
        "strcpy()",
        "copystr()",
        "stringcopy()"
    },
    1
),

new Question(
    "Which function compares two strings?",
    new string[]
    {
        "compare()",
        "strcmp()",
        "strcompare()",
        "equal()"
    },
    1
),

new Question(
    "Which function joins two strings?",
    new string[]
    {
        "strjoin()",
        "strcat()",
        "joinstr()",
        "append()"
    },
    1
),

new Question(
    "Which declaration creates a character array?",
    new string[]
    {
        "char name[20];",
        "string name[20];",
        "character name;",
        "text name[20];"
    },
    0
),

new Question(
    "What is the length of the string \"Hello\"?",
    new string[]
    {
        "4",
        "5",
        "6",
        "10"
    },
    1
),

new Question(
    "How many bytes are needed to store \"Hello\" including the null character?",
    new string[]
    {
        "5",
        "6",
        "4",
        "10"
    },
    1
),

// --------------------------------------------------
// Q76 - Q85 : FUNCTIONS
// --------------------------------------------------

new Question(
    "What is a function in C?",
    new string[]
    {
        "A variable",
        "A block of code that performs a specific task",
        "A data type",
        "A header file"
    },
    1
),

new Question(
    "Which function is automatically called when a C program starts?",
    new string[]
    {
        "start()",
        "main()",
        "begin()",
        "execute()"
    },
    1
),

new Question(
    "Which keyword is used to return a value from a function?",
    new string[]
    {
        "send",
        "return",
        "back",
        "result"
    },
    1
),

new Question(
    "Which function declaration returns an integer?",
    new string[]
    {
        "void test();",
        "int test();",
        "char test();",
        "float test();"
    },
    1
),

new Question(
    "What is a function parameter?",
    new string[]
    {
        "A value passed to a function",
        "A header file",
        "A loop",
        "A compiler"
    },
    0
),

new Question(
    "What is recursion?",
    new string[]
    {
        "A function calling itself",
        "A loop without condition",
        "A variable calling a function",
        "Using multiple files"
    },
    0
),

new Question(
    "Which type of function does not return a value?",
    new string[]
    {
        "int",
        "float",
        "void",
        "char"
    },
    2
),

new Question(
    "What is a function prototype?",
    new string[]
    {
        "Function execution",
        "Declaration of a function before its use",
        "A variable",
        "A loop"
    },
    1
),

new Question(
    "Which of the following can be passed to a function?",
    new string[]
    {
        "Variables",
        "Constants",
        "Expressions",
        "All of these"
    },
    3
),

new Question(
    "In C, arguments are normally passed to functions by:",
    new string[]
    {
        "Value",
        "Name",
        "Reference only",
        "Class"
    },
    0
),

// --------------------------------------------------
// Q86 - Q95 : POINTERS
// --------------------------------------------------

new Question(
    "What is a pointer?",
    new string[]
    {
        "A variable that stores an address",
        "A function",
        "A loop",
        "A constant"
    },
    0
),

new Question(
    "Which operator is used to declare a pointer?",
    new string[]
    {
        "&",
        "*",
        "#",
        "%"
    },
    1
),

new Question(
    "Which operator is used to get the address of a variable?",
    new string[]
    {
        "*",
        "&",
        "@",
        "#"
    },
    1
),

new Question(
    "Which operator is used to dereference a pointer?",
    new string[]
    {
        "&",
        "*",
        "%",
        "$"
    },
    1
),

new Question(
    "Which declaration creates a pointer to an integer?",
    new string[]
    {
        "int p;",
        "int *p;",
        "pointer int p;",
        "ptr int p;"
    },
    1
),

new Question(
    "What does NULL pointer mean?",
    new string[]
    {
        "Pointer pointing to nothing valid",
        "Pointer pointing to integer 0 only",
        "Pointer containing random data",
        "Pointer to a string"
    },
    0
),

new Question(
    "If int x = 10; int *p = &x;, what is *p?",
    new string[]
    {
        "Address of x",
        "10",
        "The address of p",
        "0"
    },
    1
),

new Question(
    "If int x = 20; int *p = &x;, what does p contain?",
    new string[]
    {
        "20",
        "The address of x",
        "The address of p",
        "NULL"
    },
    1
),

new Question(
    "Which operator has higher meaning for accessing the value pointed to by p?",
    new string[]
    {
        "*p",
        "&p",
        "p&",
        "p*"
    },
    0
),

new Question(
    "Pointers are especially useful for:",
    new string[]
    {
        "Dynamic memory and passing addresses",
        "Only printing text",
        "Only loops",
        "Only comments"
    },
    0
),

// --------------------------------------------------
// Q96 - Q100 : STRUCTURES, UNIONS AND FILE HANDLING
// --------------------------------------------------

new Question(
    "Which keyword is used to define a structure?",
    new string[]
    {
        "record",
        "struct",
        "structure",
        "type"
    },
    1
),

new Question(
    "Which operator is used to access a structure member using a structure variable?",
    new string[]
    {
        "->",
        ".",
        "::",
        "#"
    },
    1
),

new Question(
    "Which operator is used to access a structure member through a pointer?",
    new string[]
    {
        ".",
        "->",
        "::",
        "*."
    },
    1
),

new Question(
    "Which keyword is used to define a union?",
    new string[]
    {
        "union",
        "struct",
        "combine",
        "record"
    },
    0
),

new Question(
    "Which function is used to open a file in C?",
    new string[]
    {
        "open()",
        "fileopen()",
        "fopen()",
        "openfile()"
    },
    2
)
        };


        // --------------------------------------------------
        // GET RANDOM QUESTIONS
        // --------------------------------------------------

        List<Question> GetRandomQuestions()
        {
            List<Question> allQuestions =
                new List<Question>(questions);

            Random random = new Random();

            // Shuffle questions
            for (int i = allQuestions.Count - 1; i > 0; i--)
            {
                int j = random.Next(i + 1);

                Question temp = allQuestions[i];

                allQuestions[i] = allQuestions[j];

                allQuestions[j] = temp;
            }

            // Select 10 questions
            return allQuestions.GetRange(0, 10);
        }


        // --------------------------------------------------
        // PAGE LOAD
        // --------------------------------------------------

        int GetRemainingSeconds()
        {
            DateTime startTime =
                (DateTime)Session["QuizStartTime"];

            TimeSpan elapsed =
                DateTime.Now - startTime;

            int totalSeconds = 600;

            int remainingSeconds =
                totalSeconds - (int)elapsed.TotalSeconds;

            if (remainingSeconds < 0)
            {
                remainingSeconds = 0;
            }

            return remainingSeconds;
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Session["QuizQuestions"] =
                    GetRandomQuestions();

                Session["QuestionNo"] = 0;

                Session["Score"] = 0;

                Session["Answers"] =
                    new Dictionary<int, int>();

                // Start timer
                Session["QuizStartTime"] = DateTime.Now;

                ShowQuestion();
            }
        }


        // --------------------------------------------------
        // DISPLAY QUESTION
        // --------------------------------------------------

        void ShowQuestion()
        {
            int remainingSeconds =
                 GetRemainingSeconds();

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "timer",
                "startTimer(" + remainingSeconds + ");",
                true
            );

            int questionNo =
                (int)Session["QuestionNo"];

            List<Question> quizQuestions =
                (List<Question>)Session["QuizQuestions"];


            // Question number
            lblQuestionNo.Text =
                "Question " +
                (questionNo + 1) +
                " of " +
                quizQuestions.Count;


            // Question text
            lblQuestion.Text =
                quizQuestions[questionNo].QuestionText;


            // Clear old options
            rblOptions.Items.Clear();


            // Add options
            for (int i = 0;
                 i < quizQuestions[questionNo].Options.Length;
                 i++)
            {
                rblOptions.Items.Add(
                    new ListItem(
                        quizQuestions[questionNo].Options[i],
                        i.ToString()
                    )
                );
            }


            // --------------------------------------------------
            // SHOW PREVIOUSLY SELECTED ANSWER
            // --------------------------------------------------

            Dictionary<int, int> answers =
                (Dictionary<int, int>)Session["Answers"];

            if (answers.ContainsKey(questionNo))
            {
                rblOptions.SelectedValue =
                    answers[questionNo].ToString();
            }


            // --------------------------------------------------
            // PREVIOUS BUTTON
            // --------------------------------------------------

            btnPrevious.Enabled =
                questionNo > 0;


            // --------------------------------------------------
            // NEXT / FINISH BUTTON
            // --------------------------------------------------

            if (questionNo ==
                quizQuestions.Count - 1)
            {
                btnNext.Text = "Finish Quiz";
            }
            else
            {
                btnNext.Text = "Next →";
            }


            lblMessage.Text = "";
        }


        // --------------------------------------------------
        // SAVE ANSWER
        // --------------------------------------------------

        void SaveAnswer()
        {
            int questionNo =
                (int)Session["QuestionNo"];


            if (rblOptions.SelectedIndex == -1)
            {
                return;
            }


            Dictionary<int, int> answers =
                (Dictionary<int, int>)Session["Answers"];


            answers[questionNo] =
                rblOptions.SelectedIndex;
        }


        // --------------------------------------------------
        // NEXT BUTTON
        // --------------------------------------------------

        protected void btnNext_Click(object sender, EventArgs e)
        {
            if (rblOptions.SelectedIndex == -1)
            {
                lblMessage.Text =
                    "Please select an answer.";

                return;
            }


            SaveAnswer();


            int questionNo =
                (int)Session["QuestionNo"];


            List<Question> quizQuestions =
                (List<Question>)Session["QuizQuestions"];


            // --------------------------------------------------
            // LAST QUESTION
            // --------------------------------------------------

            if (questionNo ==
                quizQuestions.Count - 1)
            {
                CalculateScore();

                Response.Redirect("Result.aspx");

                return;
            }


            // --------------------------------------------------
            // NEXT QUESTION
            // --------------------------------------------------

            Session["QuestionNo"] =
                questionNo + 1;

            ShowQuestion();
        }


        // --------------------------------------------------
        // PREVIOUS BUTTON
        // --------------------------------------------------

        protected void btnPrevious_Click(object sender, EventArgs e)
        {
            SaveAnswer();


            int questionNo =
                (int)Session["QuestionNo"];


            if (questionNo > 0)
            {
                Session["QuestionNo"] =
                    questionNo - 1;

                ShowQuestion();
            }
        }


        // --------------------------------------------------
        // CALCULATE SCORE
        // --------------------------------------------------

        void CalculateScore()
        {
            Dictionary<int, int> answers =
                (Dictionary<int, int>)Session["Answers"];


            List<Question> quizQuestions =
                (List<Question>)Session["QuizQuestions"];


            int score = 0;


            for (int i = 0;
                 i < quizQuestions.Count;
                 i++)
            {
                if (answers.ContainsKey(i))
                {
                    if (answers[i] ==
                        quizQuestions[i].CorrectAnswer)
                    {
                        score++;
                    }
                }
            }


            Session["Score"] = score;


            Session["TotalQuestions"] =
                quizQuestions.Count;
        }
    }
}