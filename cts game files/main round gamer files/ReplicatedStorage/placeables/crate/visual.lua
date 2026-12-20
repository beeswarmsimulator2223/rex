-- Script path: game:GetService("ReplicatedStorage").placeables.crate.hitbox.visual
-- Decompile time: 5.60 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local Parent = script.Parent
local Parent_2 = Parent.Parent
local creator = Parent_2:WaitForChild("creator")
local b = Parent:WaitForChild("a"):WaitForChild("b")
local PrimaryPart = Parent_2.PrimaryPart

local function damaged() -- Line: 15; upvalues: Parent_2 (val)
    local Attribute = Parent_2:GetAttribute("Health")
    local Attribute_2 = Parent_2:GetAttribute("TotalHealth")

    if Attribute and Attribute_2 and not (Attribute_2 <= 0) then
        return Attribute / Attribute_2 < 0.95
    end

    return false
end

local function refresh()
    -- Line: 26
    -- upvalues: creator (val), LocalPlayer (val), Parent_2 (val), b (val), Parent (val)
    if creator.Value and creator.Value.Team == LocalPlayer.Team then
        local Attribute = Parent_2:GetAttribute("Health")
        local Attribute_2 = Parent_2:GetAttribute("TotalHealth")
        local v1 = if not Attribute then
            false
        else
            if not Attribute_2 then
                false
            else
                if not (Attribute_2 <= 0) then Attribute / Attribute_2 < 0.95 else false

        for k, v in pairs(b:GetChildren()) do
            if not v:GetAttribute("show") then
                v.Visible = false
            elseif v.Name ~= "hb" then
                v.Visible = true
            elseif not v1 then
                v.Visible = false
            else
                v.Visible = true
            end
        end

        for k2, i in pairs(Parent:GetChildren()) do
            if i:IsA("BoxHandleAdornment") then
                i.Visible = true
            end
        end
    end
end

;(Parent_2:GetAttributeChangedSignal("Health")):Connect(refresh)

while task.wait(0.5) do
    refresh()
end