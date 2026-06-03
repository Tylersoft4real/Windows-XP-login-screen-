#Requires AutoHotkey v2.0
#SingleInstance Force

; Fullscreen XP-style window
g := Gui("-Caption +AlwaysOnTop")
g.BackColor := "5A7EDC"

g.Show("x0 y0 w" A_ScreenWidth " h" A_ScreenHeight)

; Top banner
g.AddText("x0 y0 w" A_ScreenWidth " h60 Background003399")

; XP logo
if FileExist("xp_logo.png")
    g.AddPicture("x45 y95 w64 h64", "xp_logo.png")

; Welcome text
g.SetFont("s28 Bold cFFFFFF", "Tahoma")
g.AddText("x40 y165", "Welcome")

g.SetFont("s10 cFFFFFF", "Tahoma")
g.AddText("x40 y205", "Click your user name to log on")

; Right side user panel
g.AddText("x" (A_ScreenWidth-330) " y70 w290 h420 BackgroundA9BFF5")

users := []

Loop Files, "C:\Users\*", "D"
{
    n := A_LoopFileName

    if !(n ~= "i)Public|Default|Default User|All Users")
        users.Push(n)
}

y := 90

for user in users
{
    if FileExist("user.png")
        g.AddPicture("x" (A_ScreenWidth-310) " y" y " w48 h48", "user.png")

    btn := g.AddButton("x" (A_ScreenWidth-250) " y" y " w180 h48", user)
    btn.OnEvent("Click", UserSelected)

    y += 60
}

; Bottom bar
g.AddText("x0 y" (A_ScreenHeight-40)
    " w" A_ScreenWidth
    " h40 Background003399")

; Shutdown button
shut := g.AddButton("x20 y" (A_ScreenHeight-35) " w180 h28"
    , "Turn Off Computer")

shut.OnEvent("Click", ShutdownPC)

UserSelected(*)
{
    global g

    SplashTextOn(250, 60, "Logging In", "Loading profile...")
    Sleep(1500)
    SplashTextOff()

    g.Destroy()
}

ShutdownPC(*)
{
    Shutdown 1
}