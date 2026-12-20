-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["Ballistic Wiggler"].Base.PlayAnimation
-- Decompile time: 0.79 ms

local PlayRandomAnimation
local u13 = (script.Parent:WaitForChild("Humanoid")):LoadAnimation((script:FindFirstChildOfClass("Animation")))
u13.Looped = true

function PlayRandomAnimation() -- Line: 5; upvalues: u13 (val), PlayRandomAnimation (val)
    local v1 = math.random(7, 20)
    wait(v1)
    u13:Play()
    PlayRandomAnimation()
end

local v1 = math.random(7, 20)

wait(v1)
u13:Play()
PlayRandomAnimation()