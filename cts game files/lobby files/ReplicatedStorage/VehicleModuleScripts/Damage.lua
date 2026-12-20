-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Damage
-- Decompile time: 10.78 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local Debris = game:GetService("Debris")
local hellowch = script.Parent.HitCam.hellowch
local KillcamTrace = game.ReplicatedStorage.VehicleModuleScripts:FindFirstChild("KillcamTrace")
local u25 = KillcamTrace

if u25 then
    u25 = require(KillcamTrace)
end

local u26 = {ricoVisByShot = {}, SHOW_NON_DAMAGING_SPALL = true}

function u26.shouldShowNonDamagingSpall() -- Line: 12; upvalues: u26 (val)
    local Attribute = workspace:GetAttribute("ShowNonDamagingSpall")

    if Attribute ~= nil then
        return Attribute == true
    end

    local ShowNonDamagingSpall = shared.ShowNonDamagingSpall

    if ShowNonDamagingSpall == nil then
        return u26.SHOW_NON_DAMAGING_SPALL == true
    end

    if typeof(ShowNonDamagingSpall) == "Instance" then
        ShowNonDamagingSpall = ShowNonDamagingSpall.Value
    end

    return ShowNonDamagingSpall == true
end

local u34 = BrickColor.new(1, 0.533333, 0)
local u39 = BrickColor.new(0.99, 0.91, 0.55)
local u40 = {}
local u44 = setmetatable(
    {},
    {__mode = "k"}
)

function u26.takeUnsent(a1) -- Line: 34; upvalues: u44 (val)
    local v1
    local v2 = u44[a1]

    if not v2 then
        u44[a1] = {}
    end

    local v3 = {}

    for k, v in pairs(a1) do
        v1 = v - (v2[k] or 0)

        if v1 ~= 0 then
            v3[k] = v1
            v2[k] = v
        end
    end

    return v3
end

local u46 = {}
local u47 = {}
local HitCam = require(game.ReplicatedStorage.VehicleModuleScripts.HitCam)

function u26.createShrapVis(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 56
    -- upvalues: u47 (val), u26 (val), u40 (val), u46 (val), hellowch (val)
    local v1

    if not a7 then
        return
    end

    local Part = Instance.new("Part")
    Part.Shape = Enum.PartType.Cylinder
    Part.Material = Enum.Material.SmoothPlastic
    Part.Size = Vector3.new(a3, a4 / 280.112, a4 / 280.112)
    Part.BrickColor = a5
    local Pivot = a7:GetPivot()

    if typeof(a6) ~= "Instance" or not a6:IsA("BasePart") then
        CFrame.new(a6)
    else
        local CFrame_2 = a6.CFrame
    end

    Part.CFrame = Pivot:ToObjectSpace((CFrame.new(a1, a1 + a2)) * CFrame.new(0, 0, -a3 / 2) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966))
    Part.Name = "HELLOWCH"

    a8:AddItem(Part, 5)

    Part.Parent = a9

    if a11 and not u47[a11] then
        u47[a11] = {}
        task.delay(
            6,
            function() -- Line: 86; upvalues: u47 (upval), a11 (val), u26 (upval), u40 (upval)
                u47[a11] = nil
                u26.ricoVisByShot[a11] = nil
                u40[a11] = nil
            end
        )
    end

    if a11 then
        table.insert(u47[a11], Part)
    end

    table.sort(
        u46,
        function(a1, a2) -- Line: 97
            local v1 = a1[2]
            return a2[2] < v1
        end
    )

    for i = #u46, 6, -1 do
        v1 = u46[i]
        v1[1]:Destroy()

        if u47[v1[3]] then
            for k, v in pairs(u47[v1[3]]) do
                v:Destroy()
            end

            u47[v1[3]] = nil
            u26.ricoVisByShot[v1[3]] = nil
        end

        table.remove(u46, i)
    end

    if a5 == BrickColor.new(0, 1, 0) then
        hellowch.Value = Part.CFrame
        table.insert(
            u46,
            {Part, tick(), a11}
        )
    end

    return Part
end

function u26.Damage(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
    -- Line: 124
    -- upvalues: u25 (val), LocalPlayer (val), u26 (val), u40 (val), u34 (val), u39 (val), Debris (val), HitCam (val)
    if not a10 then
        a10 = {}
    end

    if not a3 then
        if u25 then
            u25.spall(a12, a1, a2, a5)
        end

        local HitCam_2 = LocalPlayer.PlayerGui:FindFirstChild("HitCam")
        local VP3 = HitCam_2 and HitCam_2:FindFirstChild("VP3")
        local Magnitude = (a1 - a2).Magnitude
        local Attribute = a5 and a5:GetAttribute("Health") and 0 < (a5:GetAttribute("Health"))
        local v1 = Attribute

        if VP3 and not Attribute and u26.shouldShowNonDamagingSpall() then
            local v2 = a12 or 0
            local v3 = u40[v2] or 0

            if v3 < 40 then
                u40[v2] = v3 + 1
                v1 = true
            end
        end

        if VP3 and v1 and Magnitude > 0.0001 then
            local v4 = Attribute and u34 or u39
            u26.createShrapVis(a1, (a2 - a1).Unit, Magnitude, a6 / 4, v4, a5, a11, Debris, VP3, true, a12)
        end
    end

    if a5 and a5:GetAttribute("Health") and 0 < (a5:GetAttribute("Health")) then
        local Attribute_4 = a5:GetAttribute("PartRef")

        if not a10[Attribute_4] then
            a10[Attribute_4] = -a4
        elseif a10[Attribute_4] ~= 0 then
            a10[Attribute_4] = a10[Attribute_4] - a4
        end

        HitCam.updDmgedTbl(a10)
    end

    return a10
end

return u26