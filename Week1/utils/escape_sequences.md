# Escape Sequences

| Escape sequence | Name | Explanation | Example | Output / effect |
|---|---|---|---|---|
| `\n` | Newline | Moves the cursor to the next line. | `printf("Hello\nWorld");` | `Hello`<br>`World` |
| `\t` | Horizontal tab | Inserts a horizontal tab. | `printf("Name:\tSharif");` | `Name:    Sharif` |
| `\r` | Carriage return | Moves the cursor to the beginning of the current line. | `printf("Hello\rHi");` | Typically displays `Hillo` depending on the terminal |
| `\b` | Backspace | Moves the cursor one position backward. | `printf("ABC\bD");` | Typically `ABD` |
| `\a` | Alert / Bell | Produces an audible or visual alert if supported by the terminal. | `printf("\a");` | Terminal alert |
| `\f` | Form feed | Advances to the next page/form in environments that support it. | `printf("Hello\fWorld");` | Form-feed control character |
| `\v` | Vertical tab | Inserts a vertical tab. | `printf("Hello\vWorld");` | Moves vertically according to terminal behavior |
| `\\` | Backslash | Represents a literal backslash character. | `printf("C:\\Users\\Sharif");` | `C:\Users\Sharif` |
| `\'` | Single quote | Represents a literal single quote. | `printf("\'");` | `'` |
| `\"` | Double quote | Represents a literal double quote inside a string. | `printf("\"Hello\"");` | `"Hello"` |
| `\?` | Question mark | Represents a literal question mark. Historically used to avoid trigraph interpretation. | `printf("\?");` | `?` |
| `\0` | Null character | Represents the character with value zero. It terminates C strings. | `char s[] = "Hi\0There";` | String functions see only `Hi` |
| `\ooo` | Octal character | Represents a character using an octal number. `o` = octal digit. | `printf("\101");` | `A` |
| `\xhh` | Hexadecimal character | Represents a character using hexadecimal digits. | `printf("\x41");` | `A` |
| `\uXXXX` | Unicode character | Represents a Unicode code point using exactly four hexadecimal digits. Used in wide/Unicode-oriented character literals and strings where supported. | `L"\u00E9"` | `é` |
| `\UXXXXXXXX` | Unicode character | Represents a Unicode code point using exactly eight hexadecimal digits. | `L"\U0001F600"` | 😀 |