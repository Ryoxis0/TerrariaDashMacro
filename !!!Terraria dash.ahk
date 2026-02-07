#IfWinActive, Terraria

; Track current movement key
currentDir := ""

~a::
    currentDir := "a"
return

~d::
    currentDir := "d"
return

~a up::
~d up::
    if (GetKeyState("a", "P") = 0 && GetKeyState("d", "P") = 0)
        currentDir := ""
return

Home::
    if (currentDir != "") {
        key := currentDir

        ; Temporarily release the key to simulate a double-tap
        SendInput, {%key% up}
        Sleep, 20
        SendInput, {%key% down}
        Sleep, 20
        SendInput, {%key% up}
        Sleep, 20
        SendInput, {%key% down}
    }
return
