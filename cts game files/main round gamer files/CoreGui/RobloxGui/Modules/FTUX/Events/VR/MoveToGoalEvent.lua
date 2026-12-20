-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.VR.MoveToGoalEvent
-- Decompile time: 1.53 ms

require(script.Parent.Parent.EventType)

local v1 = {Name = "MoveToGoalEvent"}
local u7 = nil

local function spawnGoalArea(a1, a2) -- Line: 11; types: a1: vector, a2: vector
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.Transparency = 1
    Part.Size = Vector3.new(math.abs(a2.X - a1.X), 1, (math.abs(a2.Z - a1.Z)))
    Part.Position = Vector3.new((a2.X + a1.X) / 2, 6.3, (a2.Z + a1.Z) / 2)
    Part.Parent = workspace

    return Part
end

function v1.StartEvent(a1) -- Line: 24; upvalues: u7 (ref)
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.Transparency = 1
    Part.Size = Vector3.new(17, 1, 18)
    Part.Position = Vector3.new(0.5, 6.300000190734863, -40)
    Part.Parent = workspace

    task.wait(1)

    u7 = Part.Touched:Connect(function(a1_2) -- Line: 32; upvalues: Part (val), a1 (val), u7 (upval)
        if (game:GetService("Players")):GetPlayerFromCharacter(a1_2.Parent) then
            Part:Destroy()
            task.wait(0.2)
            a1()

            if u7 then
                u7:Disconnect()

                u7 = nil
            end
        end
    end)
end

function v1.StopEvent() -- Line: 51; upvalues: u7 (ref)
    if u7 then
        u7:Disconnect()

        u7 = nil
    end
end

return v1