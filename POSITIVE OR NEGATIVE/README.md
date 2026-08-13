# 🔢 Positive or Negative Number Detector Using Verilog HDL

## 📌 Project Description

This project implements a **Positive or Negative Number Detector** using Verilog HDL.

The circuit accepts a signed 8-bit number and determines whether the number is:

- Positive
- Negative
- Zero

The outputs indicate the result.

```text
positive = 1 → Positive Number
negative = 1 → Negative Number
zero     = 1 → Zero
```

---

## 🎯 Objectives

The objectives of this project are:

- Understand positive and negative numbers.
- Understand signed binary numbers.
- Design a positive/negative detector using Verilog HDL.
- Detect zero separately.
- Create a Verilog testbench.
- Verify the design using simulation.
- Analyze the waveform using GTKWave.
- Upload the complete project to GitHub.

---

## 🛠️ Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- GitHub

---

## 📂 Project Structure

```text
POSITIVE-NEGATIVE-DETECTOR/
│
├── README.md
├── positive_negative_detector.v
├── positive_negative_detector_tb.v
└── simulation/
    └── positive_negative_waveform.png
```

---

## 📖 What are Positive and Negative Numbers?

A **positive number** is greater than zero.

Examples:

```text
1, 5, 10, 25, 100
```

A **negative number** is less than zero.

Examples:

```text
-1, -5, -10, -25, -100
```

Zero is neither positive nor negative.

```text
0 → Zero
```

---

## 🧠 Signed Numbers in Verilog

The input is declared as:

```verilog
input wire signed [7:0] number;
```

The keyword `signed` tells Verilog that the 8-bit input can represent both positive and negative numbers.

An 8-bit signed number can represent:

```text
-128 to +127
```

---

## 🔄 Working Principle

The circuit uses simple comparisons.

### Positive

```verilog
if (number > 0)
```

Then:

```text
positive = 1
```

### Negative

```verilog
else if (number < 0)
```

Then:

```text
negative = 1
```

### Zero

```verilog
else
```

Then:

```text
zero = 1
```

---

## 📊 Example Results

| Input | Positive | Negative | Zero |
|------:|:--------:|:--------:|:----:|
| 0 | 0 | 0 | 1 |
| 1 | 1 | 0 | 0 |
| 10 | 1 | 0 | 0 |
| 25 | 1 | 0 | 0 |
| 50 | 1 | 0 | 0 |
| 100 | 1 | 0 | 0 |
| -1 | 0 | 1 | 0 |
| -10 | 0 | 1 | 0 |
| -25 | 0 | 1 | 0 |
| -50 | 0 | 1 | 0 |
| -100 | 0 | 1 | 0 |

---

## 🔌 Input

| Signal | Width | Description |
|--------|-------|-------------|
| `number` | 8 bits | Signed input number |

---

## 📤 Outputs

| Signal | Width | Description |
|--------|-------|-------------|
| `positive` | 1 bit | 1 when number is positive |
| `negative` | 1 bit | 1 when number is negative |
| `zero` | 1 bit | 1 when number is zero |

---

## 💻 Verilog Code

```verilog
module positive_negative_detector (
    input wire signed [7:0] number,

    output reg positive,
    output reg negative,
    output reg zero
);

    always @(*) begin

        positive = 1'b0;
        negative = 1'b0;
        zero     = 1'b0;

        if (number > 0)
            positive = 1'b1;

        else if (number < 0)
            negative = 1'b1;

        else
            zero = 1'b1;

    end

endmodule
```

---

## 🧪 Testbench

The testbench verifies:

### Positive numbers

```text
1
10
25
50
100
```

### Negative numbers

```text
-1
-10
-25
-50
-100
```

### Zero

```text
0
```

The testbench also generates a VCD file for waveform analysis.

---

## ▶️ Simulation Using Icarus Verilog

### Step 1: Compile

```bash
iverilog -o positive_negative_sim positive_negative_detector.v positive_negative_detector_tb.v
```

### Step 2: Run

```bash
vvp positive_negative_sim
```

---

## 📊 Expected Output

The simulation should produce output similar to:

```text
Time=0   | Number=0    | Positive=0 | Negative=0 | Zero=1
Time=10  | Number=1    | Positive=1 | Negative=0 | Zero=0
Time=20  | Number=10   | Positive=1 | Negative=0 | Zero=0
Time=30  | Number=25   | Positive=1 | Negative=0 | Zero=0
Time=40  | Number=50   | Positive=1 | Negative=0 | Zero=0
Time=50  | Number=100  | Positive=1 | Negative=0 | Zero=0
Time=60  | Number=-1   | Positive=0 | Negative=1 | Zero=0
Time=70  | Number=-10  | Positive=0 | Negative=1 | Zero=0
Time=80  | Number=-25  | Positive=0 | Negative=1 | Zero=0
Time=90  | Number=-50  | Positive=0 | Negative=1 | Zero=0
Time=100 | Number=-100  | Positive=0 | Negative=1 | Zero=0
```

---

## 📈 Waveform Simulation

The testbench generates:

```text
positive_negative.vcd
```

Open the waveform using GTKWave:

```bash
gtkwave positive_negative.vcd
```

Add these signals:

```text
number
positive
negative
zero
```

The waveform should show:

```text
Number       Positive    Negative    Zero
------------------------------------------
0                0           0         1
1                1           0         0
10               1           0         0
25               1           0         0
50               1           0         0
100              1           0         0
-1               0           1         0
-10              0           1         0
-25              0           1         0
-50              0           1         0
-100             0           1         0
```

---

## 📸 Simulation Result

Take a screenshot of your GTKWave simulation and save it as:

```text
simulation/positive_negative_waveform.png
```

Add the screenshot to this README:

```markdown
![Positive Negative Simulation](simulation/positive_negative_waveform.png)
```

---

## ✅ Result

The **Positive or Negative Number Detector** was successfully designed and simulated using Verilog HDL.

The circuit correctly identifies positive, negative, and zero values.

Examples:

```text
+25 → Positive
-25 → Negative
  0 → Zero
```

---

## 📚 Learning Outcomes

After completing this project, you will understand:

- Positive and negative numbers
- Signed binary numbers
- 2's complement representation
- Verilog `signed` data type
- Relational operators
- Combinational logic
- Verilog `always @(*)`
- Testbench development
- Icarus Verilog simulation
- GTKWave waveform analysis
- GitHub project organization

---

## 👩‍💻 Author

**Satya Nandini**

GitHub Repository:

`positive-negative-detector`