#Requires AutoHotkey v2.0
#SingleInstance Force
; ^ = Ctrl, ! = Alt, a = Tecla A
^!a::
{
    processName := "glazewm.exe"
    glazePath := "C:\Program Files\glzr.io\GlazeWM\glazewm.exe"
    if ProcessExist(processName) {
        Run('"' glazePath '" command wm-exit', , "Hide")
    } else {
        Run('"' glazePath '"')
    }
}
