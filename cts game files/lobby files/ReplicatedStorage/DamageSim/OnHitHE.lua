-- Script path: game:GetService("ReplicatedStorage").DamageSim.OnHitHE
-- Decompile time: 20.91 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
game:GetService("PhysicsService")

local crewtbl = require(game.ReplicatedStorage:WaitForChild("crewtbl"))
game:GetService("Debris")

local Damage = require(script.Parent:WaitForChild("Damage"))

local function encryptWithKey(a1) -- Line: 7
    local v1 = ""

    for k, v in pairs(a1) do
        v1 = v1 .. string.pack("i4i4", k, v)
    end

    return v1
end

local function makePart(a1, a2) -- Line: 16
    local Part = Instance.new("Part")
    Part.CollisionGroup = "1IGNORED"
    Part.Anchored = true
    Part.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
    Part.Color = a2
    Part.Position = a1
    Part.Parent = workspace.Projectiles
end

local function dictionarySize(a1) -- Line: 26
    local v1 = 0

    if a1 then
        for k, v in next, a1 do
            v1 = v1 + 1
        end
    end

    return v1
end

local u36 = RaycastParams.new()
local u38 = RaycastParams.new()

local function penSim(a1, a2, a3, a4, a5) -- Line: 39; upvalues: u36 (val)
    local v1 = a1 + a2.Unit * 3
    u36.IncludeInstances = {a3}
    local v2 = workspace:Raycast(v1, -a2.Unit * 3, u36)

    if v2 then
        local Instance_2 = v2.Instance
    end

    local Position = v2 and v2.Position or v1 + -a2.Unit * 3

    if v2 then
        local Normal = v2.Normal
    end

    v2 = (a1 - Position).Magnitude * 280.112

    if v2 > 0.005 and v2 <= a4 then
        return v2, Position
    end

    return false, false
end

local function makeHole(a1, a2, a3, a4, a5) -- Line: 54
end

local function makeScratch(a1, a2, a3, a4, a5) -- Line: 58
end

local v1 = {}
local MultModule = require(game.ReplicatedStorage.MultModule)

local function multE(a1, a2, a3) -- Line: 66; upvalues: MultModule (val)
    if a3 ~= "HEAT" and a3 ~= "HE" and a3 ~= "HESH" and a3 ~= "ATGM" then
        return (MultModule.MultThing(a2))
    end

    return (MultModule.MultThingChem(a2))
end

local function calculateOP(a1, a2, a3, a4, a5, a6, a7) -- Line: 75
    if a7:GetAttribute("TotalHealth") and not string.find(a7.Name, "Wheel") then
        if not _G.inspectmodel then
            if a7:IsDescendantOf(a1.Hull) then
                return (math.clamp((a4 * a3 / 75) ^ 4 / a5 ^ 3 * 6, 1, 5))
            end

            if a7:IsDescendantOf(a1.Turret) then
                return (math.clamp((a4 * a3 / 75) ^ 4 / a6 ^ 3 * 6, 1, 5))
            end

            return a2
        end

        if not _G.inspectmodel:GetAttribute("heli") and not _G.inspectmodel:GetAttribute("plane") then
            if a7:IsDescendantOf(a1.Hull) then
                return (math.clamp((a4 * a3 / 75) ^ 4 / a5 ^ 3 * 6, 1, 5))
            end

            if a7:IsDescendantOf(a1.Turret) then
                return (math.clamp((a4 * a3 / 75) ^ 4 / a6 ^ 3 * 6, 1, 5))
            end

            return a2
        end

        return (math.clamp((a4 * a3 / 75) ^ 4 / 27 * 6, 1, 5))
    end

    return 1
end

local function playHitSound(a1) -- Line: 92
end

local function doHLNOW(a1, a2) -- Line: 96
    local Attribute, Transparency, _next_2, v1, v2, v3, v4, v5
    local _next = next
    local v6 = nil

    for k, v in _next, a1, v6 do
        _next_2 = next
        v5 = nil

        for k2, i in _next_2, a2, v5 do
            if k2 == v:GetAttribute("PartRef") and not v:FindFirstChild("DamageHL") then
                v1 = v:GetAttribute("Health") + i
                Attribute = v:GetAttribute("TotalHealth")
                v3 = v1 / Attribute
                v4 = v3 <= 0 and Color3.fromRGB(61, 1, 1)
                    or Color3.fromHSV(v1 / Attribute / 3, 1, 1)
                v2 = Instance.new("Highlight", v)
                v2.Name = "DamageHL"
                v2.FillColor = v4
                v2.OutlineColor = v4

                v2:AddTag("SimHL")

                v2.FillTransparency = if not (v3 <= 0) then 0.5 else 0.4
                v2.OutlineTransparency = if not (v3 <= 0) then 0.7 else 0.15

                if not v:GetAttribute("OrigTransparency") then
                    Transparency = v.Transparency
                    v:SetAttribute("OrigTransparency", Transparency)
                end

                v.Transparency = 0
            end
        end
    end
end

function v1.PenArmour(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20)
    -- Line: 121
    -- upvalues: MultModule (val), u36 (val), calculateOP (val), crewtbl (val), penSim (val), u38 (val), Damage (val)
    -- upvalues: doHLNOW (val)
    local v1, v2
    local u27 = 1

    if a15.Name == "HE" then
        u27 = 6
    elseif a15.Name == "HESH" then
        u27 = 2
    end

    local Value = a15.Parent.Parent.DamageMult.Value
    local v3 = {}
    local Value_2 = a15.ExplosiveMult.Value
    local Unit = a3.Unit
    local Name_2 = a15.Name
    local v4 = if Name_2 == "HEAT" then
        MultModule.MultThingChem(a6)
    else
        if Name_2 == "HE" then
            MultModule.MultThingChem(a6)
        else
            if Name_2 == "HESH" then
                MultModule.MultThingChem(a6)
            else
                if Name_2 ~= "ATGM" then
                    MultModule.MultThing(a6)
                else
                    MultModule.MultThingChem(a6)
    local Unit_2 = a3.Unit
    local v5 = math.deg((math.acos(-(a7:Dot(Unit_2)))))
    local v6 = if a6.Name ~= "Horizontal Drive" then
        if a6.Name ~= "Turret Ring" then
            Ray.new(a1 - a7 * 3 * v4, a7 * 3 * v4)
        else
            Ray.new(a1 + a7 * 1.5, -a7 * 1.5)
    else
        if a6:GetAttribute("NotRing") ~= true then
            Ray.new(a1 - a7 * 1, a7 * 1)
        else
            if a6.Name ~= "Turret Ring" then
                Ray.new(a1 - a7 * 3 * v4, a7 * 3 * v4)
            else
                Ray.new(a1 + a7 * 1.5, -a7 * 1.5)
    u36.IncludeInstances = {a6}
    local v7 = workspace:Raycast(v6.Origin, v6.Direction, u36)

    if v7 then
        local Instance_2 = v7.Instance
    end

    local Position = v7 and v7.Position or v6.Origin + v6.Direction

    if v7 then
        local Normal = v7.Normal
    end

    if 0.00166 < (a1 - Position).Magnitude then
        local v8 = a2 / 280.112

        if (a1 - Position).Magnitude / v4 < v8 then
            local v9

            if a12 == false and not a6:GetAttribute("Owner") then end

            v1 = math.clamp(a2 - (a1 - Position).Magnitude / 0.00357, a5 / 3, 9999)

            if not a6:GetAttribute("Owner") then
                v9 = a1
            else
                local Instance_3, Normal_2, Position_2, calculateThicknessAndDamage, v10, v11, v12, v13, v14
                local u213 = workspace.VehiclesSim["Chassis" .. a6:GetAttribute("Owner")]
                local inspectmodel = _G.inspectmodel
                local Name = u213.Name

                if not a19[Name] then
                    a19[Name] = {a9, nil, a11, a10}
                    a19[Name].dmg = {}
                end

                local Value_3 = if inspectmodel:GetAttribute("heli") then
                    3
                else
                    if not inspectmodel:GetAttribute("plane") then
                        if not inspectmodel.Turret:GetChildren()[1] then
                            0
                        else
                            inspectmodel.Turret[inspectmodel.TurretStr.Value].Config.TurretWeight.Value
                    else
                        3
                local Value_4 = if inspectmodel:GetAttribute("heli") then
                    3
                else
                    if not inspectmodel:GetAttribute("plane") then
                        if not inspectmodel.Hull:GetChildren()[1] then
                            0
                        else
                            inspectmodel.Hull[inspectmodel.HullStr.Value].Config.HullWeight.Value
                    else
                        3

                function calculateThicknessAndDamage(a1, a2, a3, a4, a5, a6_2, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18)
                    -- Line: 194
                    -- upvalues: calculateOP (upval), u213 (val), Value_2 (val), Value_4 (ref), Value_3 (ref), a19 (val)
                    -- upvalues: Name (val), u27 (ref), Value (val), a6 (val), MultModule (upval), crewtbl (upval)
                    -- upvalues: penSim (upval), u38 (upval), calculateThicknessAndDamage (val)
                    local v1

                    if not a5 then
                        return
                    end

                    if a5:GetAttribute("Owner") then
                        a16 = calculateOP(u213, a16, Value_2, a3, Value_4, Value_3, a5)

                        if a5:GetAttribute("Health") then
                            v1 = a19[Name]
                            v1.dmg = a17.Damage(a18, a2, false, (math.clamp((a3 / 24) ^ 2, 4, 10000)) * u27 * 5 * Value, a5, a3, a6_2, a7, a8, a19[Name].dmg)
                        elseif a17.shouldShowNonDamagingSpall() then
                            v1 = a19[Name]
                            v1.dmg = a17.Damage(a18, a2, false, 0, a5, a3, a6_2, a7, a8, a19[Name].dmg)
                        end
                    end

                    table.insert(a15, a5)

                    if not a6 then
                        v1 = 1
                    else
                        local Name_2 = a10.Name
                        v1 = (if Name_2 == "HEAT" then
                            MultModule.MultThingChem(a5)
                        else
                            if Name_2 == "HE" then
                                MultModule.MultThingChem(a5)
                            else
                                if Name_2 == "HESH" then
                                    MultModule.MultThingChem(a5)
                                else
                                    if Name_2 ~= "ATGM" then
                                        MultModule.MultThing(a5)
                                    else
                                        MultModule.MultThingChem(a5))
                            * a16
                            or 1
                    end

                    local v2 = if not table.find(crewtbl, a5.Name) then
                        (100 * (a1 - a2).Magnitude) ^ 2 / 100
                    else
                        0
                    local v3 = penSim(a2, a11, a5, a12 * v1 - a13 - v2, a14)

                    if v3 then
                        u38.ExcludeInstances = a15
                        local v4 = workspace:Raycast(a2 - a11 * 0.007, a11 * 20, u38)
                        local Instance_2 = v4 and v4.Instance

                        calculateThicknessAndDamage(a2, v4 and v4.Position or a2 - a11 * 0.007 + a11 * 20, a3, a4, Instance_2, a6_2, a7, a8, a9, a10, a11, a12, a13 + v3 / v1, a14, a15, a16, a17, a18)
                    end
                end

                for i = 1, (math.clamp((a5 / 30) ^ 3 * Value_2 + 10, 10, 1000)) do
                    v11 = {workspace.Projectiles, workspace.VehiclesGarage, a6}

                    for k, v in pairs(workspace.VehiclesSim:GetChildren()) do
                        if v:IsA("Model") and not v:IsA("Actor") then
                            table.insert(v11, v)
                        end
                    end

                    v12 = math.rad((math.random(-180, 180)))
                    v13 = math.rad((math.random(-180, 180)))
                    v14 = (CFrame.new(Vector3.new(0, 0, 0), -v15))
                        * CFrame.Angles(0, 0, v13)
                        * CFrame.Angles(0, v12, 0).LookVector
                    u38.ExcludeInstances = v11
                    v13 = workspace:Raycast(Position - v14 * 0.007, v14 * 30, u38)
                    Instance_3 = v13 and v13.Instance
                    Position_2 = v13 and v13.Position or Position - v14 * 0.007 + v14 * 30

                    if v13 then
                        Normal_2 = v13.Normal
                    end

                    table.insert(v11, Instance_3)

                    if Instance_3 then
                        v1 = v1 - (v9 - Position).Magnitude / 0.00357 / v4
                        calculateThicknessAndDamage(v9, Position_2, v16, v2, Instance_3, v17, v18, v10, v3, v19, v14, v1, 0, v20, v11, 1, Damage, v9)
                    end
                end

                local dmg = a19[Name].dmg
                local v21 = 0

                if dmg then
                    for k2, j in next, dmg do
                        v21 = v21 + 1
                    end
                end

                if v21 > 0 then
                    doHLNOW(v10, a19[Name].dmg)
                end
            end

            return false, v9, Unit_2, true, "Normal", a19
        end
    end

    if a12 == false and not a6:GetAttribute("Owner") then end

    if a6.Transparency == 1 or not (a15.RicochetAngle.Value < v5) then
        return false, false, Unit_2
    end

    v2 = a16 / 3
    v1 = a2 / 3

    return false, a1, Unit - 5 * Unit:Dot(a7) * a7, true, "Ricochet", a19
end

return v1