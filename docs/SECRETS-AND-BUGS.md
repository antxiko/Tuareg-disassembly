# Secrets and bugs

## How to find Zoraida

1. **Ask an informer.** He tells you the direction that is furthest from you: if she is six streets west and two north, he says west.
2. Follow it until **they contradict each other**. The informers of Zoraida's district are angry from the start, and **they lie**: they say any direction, or nothing. If nobody makes sense, you are in the right district.
3. When one **takes your money and says nothing** every time, you are at the very crossing. Look for the door.

*Checked with her in house 21: we asked at the 99 crossings outside her district and all the answers were right. Inside, 60 tries gave all four directions, and 13 silences.*

Informers do not know that the city goes round, so sometimes the way they give you is the long one.

## Where she hides is up to the video chip

Each game she is in one of the 47 houses, but the program does not draw it with random numbers. While the menu is on, 50 times a second, it asks the video chip whether a picture has just ended, and looks at **the whole answer** instead of only that. If somebody had already asked during that picture, the answer is different, and then **the hiding place moves on to the next house**.

That happens when the menu or the credits are being written. **So the longer you wait on the menu, the further down the list she goes.** If you start quickly she is in one of the first houses, at the top left of the plan.

And you always start at the other end of the city.

*We measured the chip's answers on another emulator, openMSX: nearly always 196, and 159 when the menu was being written.*

## The test routine

The game carries a routine that prints **where you are and where Zoraida is**. It is called on every turn, but its first byte was changed to a "return", so it does nothing.

![the test routine](imagenes/donde_esta_todo.gif)

*We put that byte back (0x7D03). XPANT and YPANT are your column and row, and on the right are Zoraida's: 05 05.*

## Other leftovers

- **A way out.** On every turn it still looks at the **Y** key, but no longer cares about the answer. Behind it there is a piece that went back to BASIC.
- **Two false doors.** At column 4, row 9, looking west, there are two doors that lead nowhere.
- **If the tape fails**, the loader stops for good without a word.
