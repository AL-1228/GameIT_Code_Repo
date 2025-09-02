-- LocalScript inside SubmitButton
local SubmitButton = script.Parent
local textBox = script.Parent.Parent:FindFirstChild("CodeInput")
local questionBox = script.Parent.Parent:FindFirstChild("QuestionFrame"):FindFirstChild("QuestionText")
local feedback = script.Parent.Parent:FindFirstChild("FeedbackLabel")
local hintLabel = script.Parent.Parent:FindFirstChild("HintLabel") -- optional hint GUI
local player = game.Players.LocalPlayer

-- Challenge list
local challenges = {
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
		pattern = "System%.out%.println%(\"Hello World\"%)%s*;",
		hint = 'System.out.println("Hello World!");',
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
		pattern = "int%s+sum%s*=%s*24%s*%+%s*26%s*;",
		hint = "int sum = 24 + 26;",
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
		hint = "if (input > 0) ... else if (input < 0)",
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
		hint = "while(s<=e)",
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
		pattern = "for%s*%(%s*int%s+i%s*=%s*1%s*;%s*i%s*<=%s*n%s*;%s*i%+%+%s*%)",
		hint = "for(int i=1; i<=n; i++)",
		xp = 150
	},
	{
		prompt = [[ How can you declare an array of strings?
		
		
		]],
		pattern = "String%[%]%s+%a[%w_]*%s*;",
		hint = "String[] myText;",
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
		pattern = "myMethod%(%s*%)",
		hint = "myMethod();",
		xp = 100
	},
	{
		prompt = [[ Create an object of MyClass called myObj with the correct syntax.
        ]],
		pattern = "MyClass%s+myObj%s*=%s*new%s+MyClass%(%s*%)%s*;",
		hint = "MyClass myObj = new MyClass();",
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
		hint = "catch (Exception e)",
		xp = 150
	},
	{
		prompt = "What is correct syntax to create a Date object?",
		pattern = "LocalDate%s+%a[%w_]*%s*=%s*LocalDate%.now%(%s*%)%s*;",
		hint = "LocalDate myObj = LocalDate.now();",
		xp = 150
	}
}

local currentChallenge = 1

-- Helper function to load challenge prompt
local function loadChallenge()
	local challenge = challenges[currentChallenge]
	if challenge then
		questionBox.Text = "🧠 Challenge:" .. challenge.prompt
		textBox.Text = ""
		feedback.Text = ""
		if hintLabel then
			hintLabel.Text = "💡 Hint: " .. challenge.hint
		end
	else
		questionBox.Text = "🎉 All challenges completed!"
		feedback.Text = "Great Job!!!"
	end
end

-- On submit
SubmitButton.MouseButton1Click:Connect(function()
	local input = textBox.Text
	local challenge = challenges[currentChallenge]

	if challenge and string.match(input, challenge.pattern) then
		feedback.Text = "✅ Correct!"
		feedback.TextColor3 = Color3.fromRGB(0, 200, 0)

		-- Award XP
		local awardXP = game:GetService("ReplicatedStorage"):FindFirstChild("AwardXP")
		if awardXP then
			awardXP:FireServer(challenge.xp)
		end

		-- Next challenge
		currentChallenge += 1
		wait(1.5)
		loadChallenge()
	else
		feedback.Text = "❌ Incorrect. " .. (challenge.hint or "")
		feedback.TextColor3 = Color3.fromRGB(200, 0, 0)
	end
end)

-- Initial load
loadChallenge()

