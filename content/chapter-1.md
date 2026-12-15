---
title: "Chapter 1: What even is a program?"
---

## In this chapter

By the end of this chapter, you'll be able to explain, in your own words:

- what makes a device a computer, and what a program is
- how a computer uses binary to represent information
- what source code and machine code are
- what a CPU does with a program's instructions
- the difference between a compiler and an interpreter, and the trade-offs of each

## What makes a computer a computer

I'm guessing you don't have an extra 1,000 hours to learn about computer architecture, so we'll boil things down to a handful of key components.

A **computer**, in its most basic form, is an electronic device that takes in information (**input**), processes that info using a set of stored instructions (a **program**), and produces a useful result (**output**).

You might think this applies to almost any modern gadget. Like, take a coffee maker, for example. It's electronic, you flip the switch (input), and it heats up water (output). Is that a computer? Well... not quite. Its components are all wired to do one fixed job, and there are no stored instructions it follows. If you wanted it to do something else, you'd need to rebuild it from scratch.

The secret ingredient that makes a device a computer is **programmability**: what it does comes from instructions stored in its memory, and those instructions can be modified.

Now let's take a modern, programmable coffee maker—the kind with a digital screen, a clock, and a "brew at 7:00 AM" timer. If you smashed that thing open, you'd find a tiny computer chip hidden behind the buttons. The plastic shell, water tank, and heating coil—those are just appliance parts. That chip is the actual computer; it uses those components to carry out its instructions. Here's our definition at work:

- **Input:** the time on the clock, and the buttons you press.
- **Program:** instructions stored in the chip's memory, like "when the clock hits this time, turn on the heater."
- **Output:** flipping the switch that heats the water.

Try not to get confused here. You may think you're "programming" the chip because you told the coffee maker to start heating, or set the time to a specific number. But all you're doing is providing the input. You're not writing the program. The program itself was written by programmers long before the coffee maker reached your kitchen. Writing those instructions is the job you're here to learn.

## On, off, and binary

Now here's a question for you: how exactly do we program a computer? How can we, as humans, give instructions to a machine and tell it what to do?

This may come as a surprise to you, but computers don't actually know English—or any human language, for that matter.

What computers do know is electric signals.

You probably don't have another 2,000 hours to learn about electrical engineering, so here's another summary.

A computer's circuits are made of tiny wires that carry electric signals. Each signal sits at one of two levels: a high voltage or a low voltage.[^logic-level] The computer treats high as _on_, and low as _off_. Think of a light switch: you flip it one way and the light turns on; you flip it the other way and now it's off.

On and off—that's all the computer sees. You can probably guess where we're going with this. We represent those on and off signals using a number system called **binary**, where on stands for the number 1, and off stands for the number 0.

Binary is a number system that lets us represent all sorts of information using just ones and zeros. How is a computer able to take a bunch of ones and zeros and turn them into actionable results? I dunno. That's a whole new can of worms on its own, and you don't need it to learn Java. All you need to know is that, thanks to some super smart people from the past and their genius inventions, we now have a way to communicate with the computer.

So we know what a computer is, and we know that we use binary to communicate with it. How exactly do we program it? Do we need to manually write millions of zeros and ones in order to give it instructions?

Well, back in the day, yes. Early programmers wrote their instructions as ones and zeros, then fed them into the computer by flipping switches, plugging in cables, or punching holes into paper tape and cards. You may have heard of **punch cards**: stiff paper cards where patterns of punched holes stood for characters, like numbers and letters.[^punched-card]

Thankfully we don't have to deal with that in today's world.

Writing programs as ones and zeros was slow and easy to get wrong, so programmers came up with a better way to write them.

## Source code and machine code

Alright, we're finally getting into what this course is all about: programming languages. A **programming language** is a way to write computer instructions in a human-readable format. Instead of ones and zeros, we write using a set of keywords and symbols—and when we put those instructions together, we call it **code**.

More specifically, the human-readable code that you and I will be writing is called **source code**. The binary ones and zeros that the computer runs directly are called **machine code**.[^machine-code]

Think of a programming language like a real language you'd speak in everyday life. Whenever you write in your language, there are rules you must follow in order to properly communicate—grammar, punctuation, spelling, and so on. Without these rules, you'd just be writing a bunch of gibberish. Programming languages are the same. Every language follows a set of rules, and these rules are strict as heck.

So strict, in fact, that if your source code breaks even _one_ rule, it gets rejected. The computer won't try to guess what you meant. Remember that source code is for us to read and write. The computer only cares about machine code, so we need a way to translate one into the other.

## What's the difference between a compiler and an interpreter?

Just like in real life, if we want to communicate with someone who speaks another language, we need a translator. In programming there are many types of translators, so we'll focus on the two most important ones: compilers and interpreters.

- A **compiler** is a program that translates your source code into another form, often machine code. Usually, it translates all of it before the program runs.
- An **interpreter** is a program that reads your source code and carries out each instruction as it goes, one at a time. It doesn't produce machine code for you to keep; it does the work itself.[^translators]

Think of it like following a recipe. You have this baking recipe you want to give to your friend, but your friend doesn't know your language. A compiler would translate the entire recipe into your friend's language first, before they started baking. That way they can blaze through the process as fast as possible. An interpreter would be like if you gave your friend the recipe, and they had to translate each line one at a time as they baked. They read one line, translate it, complete that step. Read another line, translate it, complete the next step. Each step is done in sequence, one by one.

In this scenario, you are the programmer, the recipe is your source code, the translated recipe is the machine code, and your friend is the **CPU** (central processing unit), the chip inside your computer that runs every instruction. When a program runs, the CPU reads its machine code one instruction after another and does the work, whether that's doing math, saving a file, or putting pixels on your screen. With an interpreter, the CPU is running the interpreter itself, which carries out your instructions for you.

As you might expect, both translators have their advantages and disadvantages:

- **Compiled:** a compiled program usually runs faster, because all of the translating was done before it started. But machine code only works on the kind of computer it was compiled for. So a program compiled for one type of CPU and operating system won't run on another.
- **Interpreted:** an interpreted program runs anywhere its interpreter is installed, but it's usually slower, since the interpreter does its work while the program runs.

You'll hear people call a language "compiled" or "interpreted", but that describes how the language is usually run, not the language itself.[^jls] Some languages even use both (foreshadowing). Speed and portability are just two reasons why people choose one language over another—there are millions of nuances and differences between languages that would be impossible to list out in full. Just know that the CPU never runs the code you write directly. It only ever runs machine code, whether that's your program after a compiler has translated it, or an interpreter that's carrying out your code for you.

## A quick history

You probably don't have another 3,000 hours to learn about the history of computer science, so here's a timeline of the greatest hits:

- **1940s:** Early electronic computers are programmed by flipping switches and plugging in cables, or by feeding in punched paper tape and cards.[^eniac] A single typo on a card meant throwing it away and punching a whole new one.
- **Late 1940s:** Programmers invent assembly language, which swaps out long, confusing strings of ones and zeros for short, human-readable nicknames. The earliest were single letters; today's look like `ADD` and `MOV`. It was still tedious, just slightly less painful.[^assembly]
- **1952:** Grace Hopper's team builds A-0, one of the first compilers, and coins the word "compiler" to describe it.[^compiler-history]
- **1957:** FORTRAN arrives as one of the first widely used programming languages, finally letting people write code using familiar math formulas instead of cryptic machine codes.[^fortran]
- **1972:** C is created, giving programmers a fast, flexible language that goes on to power major operating systems and inspire many of the languages we use today, Java included.[^c]
- **1995:** Java is released. Hey, that's what we're trying to learn right now![^java]

Phew, that's a lot of preamble just for the first chapter. Don't worry, we'll get to some actual coding soon. But first, how about I introduce you to the language we're trying to get to know: Java.

## Sources

[^logic-level]: All About Circuits, "[Logic Signal Voltage Levels](https://www.allaboutcircuits.com/textbook/digital/chpt-3/logic-signal-voltage-levels/)", from Tony R. Kuphaldt's open textbook _Lessons in Electric Circuits_: logic circuits work with two kinds of signals, "high" (1) and "low" (0).

[^punched-card]: IBM, "[The IBM punched card](https://www.ibm.com/history/punched-card)": data was stored by punching holes into each column, and programs were loaded by feeding the cards into a card reader.

[^machine-code]: Arm, "[Instruction Set Architecture (ISA)](https://www.arm.com/glossary/isa)": software "is compiled into machine code that conforms to a specific ISA", and processors that implement the same ISA can run the same machine code.

[^translators]: Wikipedia, "[Compiler](https://en.wikipedia.org/wiki/Compiler)" and "[Interpreter (computing)](<https://en.wikipedia.org/wiki/Interpreter_(computing)>)": the definitions, why interpreting is usually slower, and why interpreted code runs on any platform with a compatible interpreter. Java's own compiler, `javac`, translates source code into class files rather than machine code: Oracle, "[The javac Command](https://docs.oracle.com/en/java/javase/25/docs/specs/man/javac.html)".

[^jls]: Java's own specification says Java is "normally compiled" to bytecode: that's how it's usually run, not part of the language's rules. It also says Java "is related to C and C++": _[The Java Language Specification, Java SE 25 Edition](https://docs.oracle.com/javase/specs/jls/se25/html/jls-1.html)_, chapter 1.

[^eniac]: Penn Engineering, "[ENIAC](https://www.engineering.upenn.edu/about/history-heritage/eniac/)": its programmers set it up for each job "by plugging in cables and setting switches".

[^assembly]: University of Saskatchewan, "[Remembering a USask computing pioneer](https://www.cs.usask.ca/news/2022/remembering-a-usask-computing-pioneer.php)": in 1947, Kathleen Booth created what is "now recognized as the world's first assembly language". For the one-letter names on EDSAC (1948): Wikipedia, "[Assembly language](https://en.wikipedia.org/wiki/Assembly_language)".

[^compiler-history]: Yale University, "[Biography of Grace Murray Hopper](https://president.yale.edu/biography-grace-murray-hopper)": A-0 dates from 1952. Yale calls it "the first compiler", but that's debated: A-0 worked more like a loader or linker than a modern compiler, and Alick Glennie's Autocode is also from 1952. Both points, and the word "compiler": Wikipedia, "[Compiler](https://en.wikipedia.org/wiki/Compiler#History)", History section.

[^fortran]: IBM, "[Fortran](https://www.ibm.com/history/fortran)": Fortran "debuted" in 1957, and by the mid-1960s it "was used in most major data centers in the United States and parts of Europe".

[^c]: Dennis M. Ritchie, C's creator, "[The Development of the C Language](https://csapp.cs.cmu.edu/2e/docs/chistory.html)" (1993): C came into being between 1969 and 1973, "the most creative period" was 1972, and Unix was rewritten in C in 1973.

[^java]: Wikipedia, "[Java (programming language)](<https://en.wikipedia.org/wiki/Java_(programming_language)>)": first appeared on May 23, 1995; JDK 1.0 followed in January 1996.
