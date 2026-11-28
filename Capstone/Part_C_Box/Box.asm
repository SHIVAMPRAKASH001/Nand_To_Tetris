// Box.asm
// Capstone Project: Make the Computer Draw a Box
// Nand to Tetris - I (ETCCNT301)
// School of Engineering & Technology, K.R. Mangalam University
//
// Student Name: SHIVAM PRAKASH
// Roll Number:  2501010199
// Personal Number K: 99 (last two digits of roll number)
//
// Box Specifications for K = 99:
// - Start Row: K = 99
// - Height: 20 rows (Row 99 to Row 118)
// - Width: 16 * ((99 mod 4) + 1) = 16 * (3 + 1) = 64 pixels
//   (which equals 4 words of 16 bits each per row, starting from left edge)
// - Start Address in Screen Memory:
//     SCREEN + 32 * K = 16384 + (32 * 99) = 16384 + 3168 = 19552
//
// Operation:
// - Continuously checks keyboard input (RAM[24576] / KBD).
// - If any key is pressed (KBD != 0): fills the 64x20 box with black (-1).
// - If no key is pressed (KBD == 0): clears the 64x20 box to white (0).

(MAIN_LOOP)
    // Read the keyboard register
    @KBD
    D=M

    // If D != 0, a key is pressed -> set color to black (-1)
    @KEY_PRESSED
    D;JNE

    // Otherwise, key is released -> set color to white (0)
    @color
    M=0
    @DRAW_INIT
    0;JMP

(KEY_PRESSED)
    // Set color to -1 (16 bits of 1s = black)
    @color
    M=-1

(DRAW_INIT)
    // Initialize addr pointer to start of box: SCREEN + 32 * 99 = 19552
    @19552
    D=A
    @addr
    M=D

    // Initialize row counter: 20 rows to draw
    @20
    D=A
    @rows_left
    M=D

(ROW_LOOP)
    // Check if all 20 rows are completed
    @rows_left
    D=M
    @MAIN_LOOP
    D;JEQ          // If rows_left == 0, go back to main loop to poll keyboard

    // Fetch the current fill color (-1 or 0)
    @color
    D=M

    // Word 0 of current row (pixels 0-15)
    @addr
    A=M
    M=D

    // Move to Word 3 of current row (pixels 48-63)
    @addr
    M=M+1
    @color
    D=M
    @addr
    A=M
    M=D

    // Move to Word 1 of current row (pixels 16-31)
    @addr
    M=M+1
    @color
    D=M
    @addr
    A=M
    M=D

    // Move to Word 2 of current row (pixels 32-47)
    @addr
    M=M+1
    @color
    D=M
    @addr
    A=M
    M=D

    // Advance addr to the start of the next row.
    // Screen width is 32 words per row.
    // We already moved addr forward by 3 words (from word 0 to word 3).
    // Therefore, adding 29 words moves addr to word 0 of the next row (3 + 29 = 32).
    @29
    D=A
    @addr
    M=D+M

    // Decrement the row counter
    @rows_left
    M=M-1

    // Repeat for the next row
    @ROW_LOOP
    0;JMP
