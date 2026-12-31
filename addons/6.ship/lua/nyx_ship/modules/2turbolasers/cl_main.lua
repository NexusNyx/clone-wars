local inCannon = false
local turret
local index

local viewOffsetForward = 0
local viewOffsetUp = 78
 
net.Receive("NYX.Ship.EnterCannon", function(len, pl)
    inCannon = true
    turret = net.ReadEntity()
end)

net.Receive("NYX.Ship.ExitCannon", function(len, pl)
    inCannon = false
    turret = nil
end)

local RotateSound = CreateSound(LocalPlayer(),"ambient/tones/fan2_loop.wav")

hook.Add("Think","NYX.Ship.PlayTurnSound",function()
    if !inCannon then return end

    local MoveX = (LocalPlayer():KeyDown(IN_MOVERIGHT) and -1 or 0) + (LocalPlayer():KeyDown(IN_MOVELEFT) and 1 or 0)
    local MoveY = (LocalPlayer():KeyDown(IN_FORWARD) and -1 or 0) + (LocalPlayer():KeyDown(IN_BACK) and 1 or 0)

    if MoveY ~= 0 or MoveX ~= 0 then
        if !RotateSound:IsPlaying() then
            RotateSound:Play()
        end
    else
        if RotateSound:IsPlaying() then
            RotateSound:Stop()
        end
    end
end)
