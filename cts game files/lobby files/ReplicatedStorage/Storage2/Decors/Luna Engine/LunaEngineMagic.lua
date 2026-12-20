-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["Luna Engine"].LunaEngineMagic
-- Decompile time: 2.73 ms

local Parent = script.Parent
local AttachPart = Parent:WaitForChild("AttachPart")
local u7 = {}
local _next = next
local Children, Children_2 = Parent:GetChildren()

for k, v in _next, Children, Children_2 do
    if v:IsA("BasePart") and not string.find(v.Name, "Pivot") and v.Name ~= "AttachPart" then
        u7[v] = (AttachPart.CFrame:ToObjectSpace(v.CFrame))
    end
end

local u20 = 0
local RunService = game:GetService("RunService")
local u26 = nil
local _next_2 = next
local Descendants, Descendants_2 = Parent:GetDescendants()

for k2, i in _next_2, Descendants, Descendants_2 do
    if i:IsA("BasePart") and i ~= Parent.PrimaryPart then
        i.Anchored = true
    end
end

u26 = (RunService.Heartbeat:Connect(function(a1)
    -- Line: 23
    -- upvalues: Parent (val), u26 (ref), u20 (ref), u7 (val), AttachPart (val)
    local new, v1, v2

    if not Parent:IsDescendantOf(game.Workspace) then
        u26:Disconnect()
        return
    end

    u20 = u20 - a1 * 4

    if u20 > 6.283185307179586 then
        u20 = u20 - 6.283185307179586
    end

    for k, v in next, u7 do
        v2 = AttachPart.CFrame * CFrame.Angles(0, 0, math.sin(u20) * 0.4) * v
        new = CFrame.new
        v1 = math.abs((math.sin(u20)))
        k.CFrame = v2 * new(0, v1, 0)
    end
end))

return {}