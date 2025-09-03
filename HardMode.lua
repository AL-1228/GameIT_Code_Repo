-- LocalScript inside SubmitButton (Hard Mode)
local player = game.Players.LocalPlayer
local screenGui = script.Parent.Parent
local SubmitButton = script.Parent
local textBox = screenGui:FindFirstChild("CodeInput")
local questionBox = screenGui:FindFirstChild("QuestionFrame"):FindFirstChild("QuestionText")
local feedback = screenGui:FindFirstChild("FeedbackLabel")
local hintLabel = screenGui:FindFirstChild("HintLabel")

-- Create Start Button
local startButton = Instance.new("TextButton")
startButton.Size = UDim2.new(0.25, 0, 0.1, 0)
startButton.Position = UDim2.new(0.375, 0, 0.45, 0)
startButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
startButton.TextScaled = true
startButton.Text = "Start"
startButton.TextColor3 = Color3.fromRGB(255, 255, 255)
startButton.Parent = screenGui

-- Countdown label
local countdownLabel = Instance.new("TextLabel")
countdownLabel.Size = UDim2.new(1, 0, 1, 0)
countdownLabel.BackgroundTransparency = 1
countdownLabel.TextScaled = true
countdownLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
countdownLabel.Text = ""
countdownLabel.Visible = false
countdownLabel.Parent = screenGui

-- Hide game UI until started
SubmitButton.Visible = false
textBox.Visible = false
questionBox.Text = "Press Start to begin!"
if hintLabel then hintLabel.Visible = false end

local UserInputService = game:GetService("UserInputService")

-- Create overlay editor (transparent background)
local codeEditorGui = Instance.new("ScreenGui")
codeEditorGui.Name = "MobileCodeEditor"
codeEditorGui.ResetOnSpawn = false
codeEditorGui.IgnoreGuiInset = true
codeEditorGui.Enabled = false -- hidden by default
codeEditorGui.Parent = player:WaitForChild("PlayerGui")

-- Big multiline textbox (transparent around it)
local editorBox = Instance.new("TextBox")
editorBox.Size = UDim2.new(0.95, 0, 0.5, 0)
editorBox.Position = UDim2.new(0.025, 0, 0.25, 0)
editorBox.MultiLine = true
editorBox.ClearTextOnFocus = false
editorBox.TextWrapped = false
editorBox.TextScaled = false
editorBox.TextSize = 20
editorBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- white background just for the typing area
editorBox.TextColor3 = Color3.fromRGB(0, 0, 0)
editorBox.Font = Enum.Font.Code
editorBox.Parent = codeEditorGui

-- Done button (floating)
local doneBtn = Instance.new("TextButton")
doneBtn.Size = UDim2.new(0.25, 0, 0.08, 0)
doneBtn.Position = UDim2.new(0.375, 0, 0.78, 0)
doneBtn.Text = "✅ Done"
doneBtn.TextScaled = true
doneBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
doneBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
doneBtn.Font = Enum.Font.SourceSansBold
doneBtn.Parent = codeEditorGui

-- Mobile hook
if UserInputService.TouchEnabled then
	textBox.Focused:Connect(function()
		-- Open overlay editor instead of small box
		textBox:ReleaseFocus()
		editorBox.Text = textBox.Text
		codeEditorGui.Enabled = true
		editorBox:CaptureFocus()
	end)

	doneBtn.MouseButton1Click:Connect(function()
		-- Save back to original textbox
		textBox.Text = editorBox.Text
		codeEditorGui.Enabled = false
	end)
end


-- ✅ Hard Mode Challenge Pool (20 questions total, will randomize & pick 10)
local challengePool = {
	{
		prompt = [[
		
import java.io.*;

public class Exercise {
    public static void main(String[] args) {
        _________________________
    }
}

Output: Hello World!
]],
		pattern = "System%s*%.%s*out%s*%.%s*println%s*%(%s*\"Hello World!?\"%s*%)%s*;?",
		hint = '',
		xp = 100
	},
	{
		prompt = [[
		
public class Exercise {
    public static void main(String[] args) {
        ___________________
        System.out.println(sum);
    }
}

Output: 50
]],
		pattern = {"int%s+sum%s*=%s*24%s*%+%s*26%s*%;",  -- matches int sum = 24 + 26;
					"int%s+sum%s*=%s*50%s*%;",           -- matches int sum = 50;
					"int%s+sum%s*=%s*%d+%s*%+%s*%d+%s*%;"},
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Complete the Java program to check if a number
is positive or negative (with else if).

import java.util.Scanner;
public class Exercise1 {

    
  public static void main(String[] args)
    {
        Scanner in = new Scanner(System.in);
        System.out.print("Input number: ");
        int input = in.nextInt();

        _________
        {
            System.out.println("Number is positive");
        }
        ____________
        {
            System.out.println("Number is negative");
        }
        else
        {
            System.out.println("Number is zero");
        }
    }
}
]],
		pattern = "if%s*%(%s*input%s*>%s*0%s*%)",
		hint = "seperate 2 answers with comma",
		xp = 150
	},
	{
		prompt = [[ Complete the while loop program where it prints all natural numbers from 1 to n.

import java.util.Scanner;
class Natural_Number {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        System.out.print("Enter The Starting Number : ");
        int s = input.nextInt();
        System.out.print("Enter The Ending Number : ");
        int e = input.nextInt();

        _______
        {
            System.out.println(s);
            s++;
        }
    }
}
]],
		pattern = "while%s*%(%s*s%s*<=%s*e%s*%)",
		hint = "",
		xp = 150
	},
	{
		prompt = [[ Complete the for loop program to print 1 to n."
		
import java.util.Scanner;
public class for_loop {
    public static void main(String args[]) {
        System.out.print("Enter The Limit : ");
        Scanner in = new Scanner(System.in);
        int n = in.nextInt();

        ______________
        {
            System.out.println(i);
        }
    }
}
]],
		pattern = "for%s*%(%s*int%s*i%s*=%s*1%s*;%s*i%s*<=%s*n%s*;%s*i%+%+%s*%)",
		hint = "",
		xp = 150
	},
	{
		prompt = [[ How can you declare an array of strings?
		
		
		]],
		pattern = "String%[%]%s+%a[%w_]*%s*;",
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Insert the missing part to call myMethod from main.
		
static void myMethod() {
    System.out.println("I just got executed!");
}

public static void main(String[] args) {
    _________ ;
}
]],
		pattern = "myMethod%s*%(%s*%)",
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Create an object of MyClass called myObj with the correct syntax.
        ]],
		pattern = "MyClass%s+myObj%s*=%s*new%s+MyClass%(%s*%)%s*;",
		hint = "",
		xp = 150
	},
	{
		prompt = [[ Insert missing parts to handle error with try-catch.

try {
    int[] myNumbers = {1, 2, 3};
    System.out.println(myNumbers[10]);
} ____________ {
    System.out.println("Something went wrong.");
}
		]],
		pattern = "catch%s*%(%s*Exception%s+%a[%w_]*%s*%)",
		hint = "",
		xp = 150
	},
	{
		prompt = "What is correct syntax to create a Date object?",
		pattern = "LocalDate%s+%a[%w_]*%s*=%s*LocalDate%.now%(%s*%)%s*;",
		hint = "",
		xp = 150
	},
	--11
	{
		prompt = [[ Fill in the missing line to create an object of Car and print its model.


public class Car {
    String model;

    public Car(String m){
        model = m;
    }

    public static void main(String[] args) {
        __________________
        System.out.println(myCar.model);
    }
}

Output: Toyota
]],
		pattern = "Car%s+myCar%s*=%s*new%s+Car%s*%(%s*\"Toyota\"%s*%)%s*;",
		hint = '',
		xp = 100
	},
	--12
	{
		prompt = [[ Insert the missing code to call the method.
Topic OOP - Method Call:

class Animal {
    void makeSound() {
        System.out.println("Woof!");
    }
}

public class Main {
    public static void main(String[] args){
        Animal dog = new Animal();
        ______
    }
}

Output: Woof!
]],
		pattern = "dog%.makeSound%(%s*%)%s*;",
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Complete the exception handling code to catch the division by zero error.
Topic Exception Handling - Divide by Zero:

public class Main {
    public static void main(String[] args) {
        try {
            int result = 10 / 0;
        } ______ {
            System.out.print("Cannot divide by zero");
        }
    }
}
]],
		pattern = "catch%s*%(%s*ArithmeticException%s+%a[%w_]*%s*%)",
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Insert the missing code to get the current date.
Topic DateTime - Current Date:

import java.time.LocalDate;

public class Main {
    public static void main (String[] args) {
        ______________
        System.out.println(today);
    }
}
]],
		pattern = "LocalDate%s+today%s*=%s*LocalDate%.now%(%s*%)%s*;",
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Fill in the missing line to print the person’s name using the getter method.
Topic OOP - Getter:

class Person {
    private String name = "Alice";
    public String getName() {
        return name;
    }
}

public class Main {
    public static void main(String[] args) {
        Person p = new Person();
        ____________
    }
}

Output: Alice
]],
		pattern = {"System%.out%.println%(%s*p%.getName%(%s*%)%s*%)%s*;",
					"System%.out%.print%(%s*p%.getName%(%s*%)%s*%)%s*;"},
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Insert the missing Line of code to calculate and print the product of two numbers.
Topic Arithmetic:

public class Main {
    public static void main(String[] args) {
        int x = 7;
        int y = 3;
        ___________
    }
}

Output: 21
]],
		pattern = {"System%.out%.println%(%s*x%s*%*%s*y%s*%)%s*;",
					"System%.out%.println%(%s*y%s*%*%s*x%s*%)%s*;",
					"System%.out%.print%(%s*x%s*%*%s*y%s*%)%s*;",
					"System%.out%.print%(%s*y%s*%*%s*x%s*%)%s*;"},
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Insert the missing code to handle the error.
Topic Exception Handling - Array:

public class Main {
    public static void main(String[] args) {
        try {
            int[] nums = {1, 2, 3};
            System.out.println(nums[5]);
        } __________ {
            System.out.println("Index out of range");
        }
    }
}
]],
		pattern = "catch%s*%(%s*ArrayIndexOutOfBoundsException%s+%a[%w_]*%s*%)",
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Insert the missing code to convert a string to uppercase.
Topic String Method:

public class Main {
    public static void main(String[] args) {
        String text = "java";
        ______________
    }
}

Output: JAVA
]],
		pattern = {"System%.out%.println%(%s*text%.toUpperCase%(%s*%)%s*%)%s*;",
					"System%.out%.print%(%s*text%.toUpperCase%(%s*%)%s*%)%s*;"},
		hint = "",
		xp = 100
	},
	{
		prompt = [[ OOP - Class Field Access: Fill in the missing code to print the book’s title.
Topic OOP - Class Field Access:

class Book {
    String title = "Java Basics";
}

public class Main {
    public static void main(String[] args) {
        Book myBook = new Book();
        _________
    }
}
]],
		pattern = {"System%.out%.println%(%s*myBook%.title%s*%)%s*;",
				"System%.out%.print%(%s*myBook%.title%s*%)%s*;"},
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Insert the missing line of code to print the sum of two numbers.
Topic Arithmetic - Sum of Two Variables:

public class Main {
    public static void main(String[] args) {
        int a = 15;
        int b = 25;
        ________________
    }
}

Output: 40
]],
		pattern = {"System%.out%.println%(%s*a%s*%+%s*b%s*%)%s*;",
					"System%.out%.print%(%s*a%s*%+%s*b%s*%)%s*;",
					"System%.out%.println%(%s*b%s*%+%s*a%s*%)%s*;",
					"System%.out%.print%(%s*b%s*%+%s*a%s*%)%s*;"},
		hint = "",
		xp = 100
	},
	{
		prompt = [[ Fill in the missing line to demonstrate the exception NullPointerException
Exception Handling - NullPointerException:

public class Main {
	public static void main(String[] args) {
	try {
	    String text = null;
	    _______________
	} catch (NullPointerException e) {
	    System.out.println("Null value encountered");
	}
	}
}
Output: Null value encountered
]],
		pattern = {"System%.out%.println%(%s*text%.length%s*%(%s*%)%s*%)%s*;",
				"System%.out%.print%(%s*text%.length%s*%(%s*%)%s*%)%s*;"},
		hint = "",
		xp = 100
	},

	-- 22
	{
		prompt = [[ Fill in the missing line to call the method and print the result.
OOP - Method Call:

class Calculator {
    int add(int x, int y) {
        return x + y;
    }
}

public class Main {
    public static void main(String[] args) {
        Calculator calc = new Calculator();
        _______________________
    }
}
Output: 15
]],
		pattern = {"System%.out%.println%(%s*calc%.add%s*%(%s*10%s*,%s*5%s*%)%s*%)%s*;",
					"System%.out%.print%(%s*calc%.add%s*%(%s*10%s*,%s*5%s*%)%s*%)%s*;",
					"System%.out%.print%(%s*calc%.add%s*%(%s*5%s*,%s*10%s*%)%s*%)%s*;",
					"System%.out%.println%(%s*calc%.add%s*%(%s*5%s*,%s*10%s*%)%s*%)%s*;"},
		hint = "",
		xp = 100
	},

	-- 23
	{
		prompt = [[ Insert the missing line to print the remainder of two numbers.
Arithmetic - Remainder Calculation:

public class Main {
    public static void main(String[] args) {
        int num = 29;
        int divisor = 5;
        ______________________
    }
}
Output: 4
]],
		pattern = {"System%.out%.println%(%s*num%s*%%%s*divisor%s*%)%s*;",
					"System%.out%.print%(%s*num%s*%%%s*divisor%s*%)%s*;",
					"int%s+r%s*=%s*num%s*%%%s*divisor%s*;%s*System%.out%.println%(%s*r%s*%)%s*;",
					"int%s+r%s*=%s*num%s*%%%s*divisor%s*;%s*System%.out%.print%(%s*r%s*%)%s*;"},
		hint = "",
		xp = 100
	},

	-- 24
	{
		prompt = [[ Complete the code so that Dog overrides the sound() method.
Inheritance:

class Animal {
    void sound() {
        System.out.println("Animal sound");
    }
}

class Dog extends Animal {
    ______________________
}

public class Main {
    public static void main(String[] args) {
        Dog d = new Dog();
        d.sound();
    }
}
Output: Bark
]],
		pattern = {"void%s+sound%s*%(%s*%)%s*{[%s\r\n]*System%.out%.println%(%s*\"Bark\"%s*%)%s*;[%s\r\n]*}",
					"void%s+sound%s*%(%s*%)%s*{[%s\r\n]*System%.out%.print%(%s*\"Bark\"%s*%)%s*;[%s\r\n]*}"},
		hint = "",
		xp = 100
	},

	-- 25
	{
		prompt = [[ Fill in the missing line to create a Student object with the name “John”.
OOP - Constructor with Parameters:

class Student {
    String name;
    public Student(String n) {
        name = n;
    }
}

public class Main {
    public static void main(String[] args) {
        _________________________
        System.out.println(s1.name);
    }
}
Output: John
]],
		pattern = "Student%s+s1%s*=%s*new%s+Student%s*%(%s*\"John\"%s*%)%s*;",
		hint = "",
		xp = 100
	},

	-- 26
	{
		prompt = [[ Fill in the missing code to print “Java Programming”.
Output-Based - String Concatenation:

public class Main {
    public static void main(String[] args) {
        String first = "Java";
        String last = "Programming";
        ___________________________
    }
}
Output: Java Programming
]],
		pattern = {"System%.out%.println%(%s*first%s*%+%s*\" \"%s*%+%s*last%s*%)%s*;",
					"String%s+full%s*=%s*first%s*%+%s*\" \"%s*%+%s*last%s*;%s*System%.out%.println%(%s*full%s*%)%s*;"},
		hint = "",
		xp = 100
	},

	-- 27
	{
		prompt = [[ Fill in the missing code to append the missing word of the output.
StringBuilder Append:

public class Main {
    public static void main(String[] args) {
        StringBuilder sb = new StringBuilder("Hello");
        _______________________
        System.out.println(sb);
    }
}
Output: Hello World
]],
		pattern = "sb%.append%(%s*\" World\"%s*%)%s*;",
		hint = "",
		xp = 100
	},

	-- 28
	{
		prompt = [[ Insert the missing code to catch the custom exception.
Exception Handling:

class MyException extends Exception {
    public MyException(String msg) {
        super(msg);
    }
}

public class Main {
    public static void main(String[] args) {
        try {
            throw new MyException("Custom error occurred");
        } __________________ {
            System.out.println(e.getMessage());
        }
    }
}
]],
		pattern = "catch%s*%(%s*MyException%s+%a[%w_]*%s*%)",
		hint = "",
		xp = 100
	},

	-- 29
	{
		prompt = [[ Complete the code to calculate and print the factorial.
Factorial of a Number:

for (int i = 1; i <= n; i++) {
    ________________
}
Output if n=5: 120
]],
		pattern = {"fact%s*=%s*fact%s*%*%s*i%s*%;", 
					"fact%s*%*=%s*i%s*%;"},
		hint = "",
		xp = 100
	},

	-- 30
	{
		prompt = [[ Fill in the missing line to convert a string into lowercase.
String Lowercase:

public class Main {
    public static void main(String[] args) {
        String word = "JAVA";
        ______________________
    }
}
Output: java
]],
		pattern = {"System%.out%.println%(%s*word%.toLowerCase%s*%(%s*%)%s*%)%s*;",
					"System%.out%.print%(%s*word%.toLowerCase%s*%(%s*%)%s*%)%s*;"},
		hint = "",
		xp = 100
	}
}


-- Shuffle and slice helper
local function shuffle(tbl)
	for i = #tbl, 2, -1 do
		local j = math.random(i)
		tbl[i], tbl[j] = tbl[j], tbl[i]
	end
end

local challenges = {}
local function prepareChallenges()
	challenges = table.clone(challengePool)
	shuffle(challenges)
	-- only keep 10
	while #challenges > 10 do
		table.remove(challenges)
	end
end

-- State
local currentChallenge = 1
local correctAnswers = 0
local answered = false

-- Load challenge
local function loadChallenge()
	local challenge = challenges[currentChallenge]
	answered = false
	if challenge then
		questionBox.Text = "🧠 Challenge:\n" .. challenge.prompt
		textBox.Text = ""
		feedback.Text = ""
		if hintLabel then
			hintLabel.Text = "💡 Hint: " .. challenge.hint
			hintLabel.Visible = true
		end
	else
		-- Show score
		questionBox.Text = "🎉 Quiz completed!\nYou got " .. correctAnswers .. " / " .. #challenges .. " correct!"
		local rs = game:GetService("ReplicatedStorage")
		local badgeEvent = rs:FindFirstChild("AwardBadge")
		if badgeEvent then
			badgeEvent:FireServer("Hard", correctAnswers)
		end
		feedback.Text = "Press Start to try again."
		SubmitButton.Visible = false
		textBox.Visible = false
		if hintLabel then hintLabel.Visible = false end
		wait(5)
		startButton.Visible = true
		questionBox.Text = "Press Start to begin!"
		feedback.Text = ""
	end
end

-- Submit answer (with multiple pattern check)
SubmitButton.MouseButton1Click:Connect(function()
	if answered then return end
	answered = true

	local input = textBox.Text
	local challenge = challenges[currentChallenge]

	local correct = false
	if challenge then
		-- check single pattern
		if type(challenge.pattern) == "string" then
			correct = string.match(input, challenge.pattern) ~= nil
			-- check multiple patterns (for OR)
		elseif type(challenge.pattern) == "table" then
			for _, p in ipairs(challenge.pattern) do
				if string.match(input, p) then
					correct = true
					break
				end
			end
		end
	end

	if correct then
		feedback.Text = "✅ Correct!"
		feedback.TextColor3 = Color3.fromRGB(0, 200, 0)
		correctAnswers += 1
		local awardXP = game:GetService("ReplicatedStorage"):FindFirstChild("AwardXP")
		if awardXP then
			awardXP:FireServer(challenge.xp)
		end
	else
		feedback.Text = "❌ Incorrect."
		feedback.TextColor3 = Color3.fromRGB(200, 0, 0)
	end

	currentChallenge += 1
	wait(1.5)
	loadChallenge()
end)

-- Countdown
local function startCountdown()
	countdownLabel.Visible = true
	for i = 3, 1, -1 do
		countdownLabel.Text = tostring(i)
		wait(1)
	end
	countdownLabel.Visible = false
	SubmitButton.Visible = true
	textBox.Visible = true
	loadChallenge()
end

-- Start button
startButton.MouseButton1Click:Connect(function()
	startButton.Visible = false
	currentChallenge = 1
	correctAnswers = 0
	prepareChallenges()
	startCountdown()
end)