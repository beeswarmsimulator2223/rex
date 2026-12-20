-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["Spinny Light"].spinnylight
-- Decompile time: 1.21 ms

local Parent = script.Parent
local Sight = Parent:WaitForChild("Sight")
local pivot = Parent:WaitForChild("pivot")
local u24 = CFrame.new(-0.101570129, 0.243004918, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
local u25 = 0
local RunService = game:GetService("RunService")
local u31 = nil
u31 = (RunService.Heartbeat:Connect(function(a1)
    -- Line: 13
    -- upvalues: Parent (val), u31 (ref), u25 (ref), Sight (val), pivot (val), u24 (val)
    if not Parent:IsDescendantOf(game.Workspace) then
        u31:Disconnect()
        return
    end

    u25 = u25 - a1 * 10

    if u25 > 6.283185307179586 then
        u25 = u25 - 6.283185307179586
    end

    Sight.CFrame = pivot.CFrame * CFrame.Angles(0, u25, 0) * u24
end))

return {}