-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["cat turret"].catTurret
-- Decompile time: 4.70 ms

local Parent = script.Parent
local AttachPart = Parent:WaitForChild("AttachPart")
local Main = Parent:WaitForChild("Main")
local Pivot = Parent:WaitForChild("Pivot")
local u28 = CFrame.new(0, -0.178710938, -0.701183438, 1, 0, 0, 0, 0, 1, 0, -1, 0)
local u29 = {}
local u30 = {}
local _next = next
local Children, Children_2 = Parent:GetChildren()

for k, v in _next, Children, Children_2 do
    if v.Name == "ToPivot" then
        u29[v] = (Pivot.CFrame:ToObjectSpace(v.CFrame))
    elseif v:IsA("BasePart") and not string.find(v.Name, "Pivot") and v.Name ~= "AttachPart" then
        u30[v] = (AttachPart.CFrame:ToObjectSpace(v.CFrame))
    end
end

local u43 = 0
local RunService = game:GetService("RunService")
local u49 = nil
local _next_2 = next
local Descendants, Descendants_2 = Parent:GetDescendants()

for k2, i in _next_2, Descendants, Descendants_2 do
    if i:IsA("BasePart") and i ~= Parent.PrimaryPart then
        i.Anchored = true
    end
end

u49 = (RunService.Heartbeat:Connect(function(a1)
    -- Line: 29
    -- upvalues: Parent (val), u49 (ref), u43 (ref), Pivot (val), Main (val), u28 (val), u29 (val), u30 (val)
    -- upvalues: AttachPart (val)
    local new, v1, v2

    if not Parent:IsDescendantOf(game.Workspace) then
        u49:Disconnect()
        return
    end

    u43 = u43 - a1 * 4

    if u43 > 6.283185307179586 then
        u43 = u43 - 6.283185307179586
    end

    Pivot:PivotTo((Main:GetPivot()) * u28 * (CFrame.Angles(math.abs((math.sin(u43))) - 0.17453292519943295, 0, 0)))

    for k, v in next, u29 do
        k.CFrame = Pivot.CFrame * v
    end

    for k2, i in next, u30 do
        v2 = AttachPart.CFrame * CFrame.Angles(0, 0, math.sin(u43) * 0.4) * i
        new = CFrame.new
        v1 = math.abs((math.sin(u43)))
        k2.CFrame = v2 * new(0, v1, 0)
    end
end))

return {}