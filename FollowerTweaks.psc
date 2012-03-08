Scriptname FollowerTweaks extends Quest

Actor[] Property Followers Auto
int Property MaxFollowers = 5 Auto

Function AddFollower(Actor akFollower)
    if Followers.Length < MaxFollowers
        Followers.Add(akFollower)
        akFollower.SetPlayerTeammate(true)
    endif
EndFunction

Function TeleportFollowers()
    int i = 0
    while i < Followers.Length
        Followers[i].MoveTo(Game.GetPlayer())
        i += 1
    endWhile
EndFunction

Function SetCombatStyle(int style)
    int i = 0
    while i < Followers.Length
        if style == 0
            Followers[i].SetAV("Aggression", 0)
        elseif style == 1
            Followers[i].SetAV("Aggression", 2)
        endif
        i += 1
    endWhile
EndFunction
