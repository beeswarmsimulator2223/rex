-- Script path: game:GetService("ReplicatedStorage").DamageSim.OnHit
-- Decompile time: 78.36 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local CollectionService = game:GetService("CollectionService")

game:GetService("Debris")

local function encryptWithKey(a1) -- Line: 5
    local v1 = ""

    for k, v in pairs(a1) do
        v1 = v1 .. string.pack("i4i4", k, v)
    end

    return v1
end

local u18 = RaycastParams.new()
local u19 = {}

local function penSim(a1, a2, a3, a4, a5) -- Line: 17; upvalues: u19 (val), u18 (val)
    local v1 = math.max(3.57, a4 / 280.112)
    local v2 = a1 + a2.Unit * v1
    u19[1] = a3
    u18.IncludeInstances = u19
    local v3 = workspace:Raycast(v2, -a2.Unit * v1, u18)

    if v3 then
        local Instance_2 = v3.Instance
    end

    local Position = v3 and v3.Position or v2 + -a2.Unit * v1

    if v3 then
        local Normal = v3.Normal
    end

    v3 = (a1 - Position).Magnitude * 280.112

    if v3 > 0.005 and v3 <= a4 then
        return v3, Position
    end

    return false, false
end

local function dictionarySize(a1) -- Line: 34
    local v1 = 0

    if a1 then
        for k, v in next, a1 do
            v1 = v1 + 1
        end
    end

    return v1
end

local function makePart(a1, a2, a3) -- Line: 46
    local v1 = a2 or Color3.new(1, 0, 0)
    local v2 = Instance.new("Part", workspace.Projectiles)
    v2.Name = "makepart"
    v2.Anchored = true
    v2.CollisionGroup = "1IGNORED"
    v2.Size = a3 or Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
    v2.Color = v1
    v2.Position = a1
end

local Damage = require(script.Parent.Damage)

local function yupppp(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11) -- Line: 60; upvalues: Damage (val)
    if a5:GetAttribute("Owner") and a5:GetAttribute("Health") then
        if a10 ~= "AP" and a10 ~= "APHE" then
            if a10 ~= "APDS" and a10 ~= "APFSDS" and not a11:GetAttribute("Kinetic") then
                if a10 ~= "HEAT" and a10 ~= "ATGM" then
                    return a9
                end

                return (Damage.Damage(a1, a2, false, math.clamp((a3 / 20) ^ 2, 1, 10000), a5, a3, a6, a7, a8, a9))
            end

            return (Damage.Damage(a1, a2, false, (math.clamp((a3 / 30) ^ 2, 1, 10000)) * math.clamp(a4 / 700, 1, 10) ^ 2, a5, a3, a6, a7, a8, a9))
        end

        return (Damage.Damage(a1, a2, false, (math.clamp((a3 / 25) ^ 2, 1, 10000)) * math.clamp(a4 / 700, 1, 10) ^ 2, a5, a3, a6, a7, a8, a9))
    end

    if Damage.shouldShowNonDamagingSpall() and a5:GetAttribute("Owner") then
        a9 = Damage.Damage(a1, a2, false, 0, a5, a3, a6, a7, a8, a9)
    end

    return a9
end

local v1 = {}
local MultModule = require(game.ReplicatedStorage.MultModule)

local function doHLNOW(a1, a2) -- Line: 81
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

local function randomVectorInCone(a1, a2) -- Line: 106
    local v1 = Vector3.new(math.random() - 0.5, math.random() - 0.5, (math.random()) - 0.5)
    local v2 = v1 - v1:Dot(a1) * a1

    return (a1 * math.cos(a2) + v2.Unit * math.sin(a2)).Unit
end

local function addRandomSpread(a1, a2) -- Line: 113; upvalues: randomVectorInCone (val)
    return (randomVectorInCone(a1, a2 * 3.141592653589793))
end

local function multE(a1, a2, a3, a4) -- Line: 120; upvalues: MultModule (val)
    local Attribute = a3:GetAttribute("Tandem") and not a4:GetAttribute("TandemUsed")

    if Attribute then
        a4:SetAttribute("TandemUsed", true)
    end

    if a3.Name ~= "HEAT" and a3.Name ~= "HE" and a3.Name ~= "HESH" then
        if not a4:GetAttribute("Kinetic") and a3.Name == "ATGM" then
            if a2.Name == "ERA" and Attribute then
                return 50
            end

            return (MultModule.MultThingChem(a2))
        end

        local v1 = false

        if a3:GetAttribute("AntiERA") == true then
            v1 = not a4:GetAttribute("AntiERAUsed")
        end

        if a2.Name ~= "ERA" then
            return (MultModule.MultThing(a2))
        end

        if not v1 and not a4:GetAttribute("Kinetic") then
            return (MultModule.MultThing(a2))
        end

        a4:SetAttribute("AntiERAUsed", true)

        local Attribute_2 = a2:GetAttribute("KEMult")

        return Attribute_2 and Attribute_2 * 4 or 50
    end

    if a2.Name == "ERA" and Attribute then
        return 50
    end

    return (MultModule.MultThingChem(a2))
end

local function getAPFSDSIndex(a1, a2, a3, a4) -- Line: 146
    local v1 = 1 + a1 / 60 * (a2 - 1)
    return 1 + (math.min(a3 / math.cos((math.rad(a1))) / a4, 1)) * (v1 - 1)
end

local function getOtherIndex(a1, a2, a3, a4) -- Line: 152
    local v1 = math.sin((math.rad(a1)))
    return math.min(a3 / math.cos((math.rad(a2))) / a4, 1) * (v1 - 1) + 1
end

function v1.PenArmour(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20)
    -- Line: 158
    -- upvalues: CollectionService (val), multE (val), yupppp (val), penSim (val), doHLNOW (val)
    -- upvalues: randomVectorInCone (val)
    local Attribute, Instance_2, Instance_3, Instance_4, Instance_5, Magnitude_2, Magnitude_3, Magnitude_4,
        Magnitude_5, Magnitude_6, Name, Normal, Normal_2, Normal_3, Part, Penetration60, Position, Position_2,
        Position_3, Position_4, Unit, Unit_3, Value, Value_2, Value_5, _next, calculateThickness, dbgLos, dmg,
        reportPen, resetIgnore2, u1549, u1550, u170, u173, u174, u175, u1802, u1834, v1, v2, v3, v4, v5, v6, v7, v8,
        v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28
    local dispatch = 0

    while true do
        if dispatch < 73 then
            if dispatch < 36 then
                if dispatch < 18 then
                    if dispatch < 9 then
                        if dispatch < 4 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    v3 = a19
                                    dispatch = if v3 then 2 else 1
                                else
                                    v3 = {}
                                    dispatch = 2
                                end
                            elseif dispatch < 3 then
                                u1834 = v3
                                Value_2 = a15.Penetration.Value
                                v4 = CollectionService:HasTag(a6, "DestructibleObjects")
                                dispatch = if a15.Name == "HEAT" then 4 else 3
                            elseif a15.Name ~= "ATGM" then
                                v1 = a2
                                dispatch = 17
                            else
                                dispatch = 4
                            end
                        elseif dispatch < 6 then
                            if not (dispatch < 5) then
                                Attribute = a20:GetAttribute("penLastHit")
                                v6 = not Attribute
                                dispatch = if v6 then 9 else 6
                            elseif a20:GetAttribute("Kinetic") then
                                v1 = a2
                                dispatch = 13
                            else
                                dispatch = 5
                            end
                        elseif dispatch < 7 then
                            dispatch = if a2 == a15.Penetration.Value then 8 else 7
                        else
                            v6 = not (dispatch < 8)
                            dispatch = 9
                        end
                    elseif dispatch < 13 then
                        if dispatch < 11 then
                            if dispatch < 10 then
                                dispatch = if not v6 then 11 else 10
                            else
                                Attribute = a1
                                dispatch = 11
                            end
                        elseif dispatch < 12 then
                            v8 = 0.03 * a15.Penetration.Value * 280.112 / a5
                                * math.abs((a1 - Attribute).Magnitude)
                            v7 = a2
                            v1 = math.clamp(a2 - v8, 0, a15.Penetration.Value)
                            dispatch = if not workspace:GetAttribute("PenDebug") then 13 else 12
                        else
                            print(string.format("[PenDebug]   standoff %s on %s | first=%s | gap=%.2f studs | charge=%.1fmm | pen %.1f -> %.1f", a15.Name, a6.Name, tostring(v6), (a1 - Attribute).Magnitude, v8, v7, v1))

                            dispatch = 13
                        end
                    elseif dispatch < 15 then
                        dispatch = if dispatch < 14 then
                            if v1 ~= 0 then 17 else 14
                        else
                            if not workspace:GetAttribute("PenDebug") then 16 else 15
                    elseif dispatch < 16 then
                        print(string.format("[PenDebug]   JET DEAD (standoff) %s on %s", a15.Name, a6.Name))

                        dispatch = 16
                    elseif dispatch < 17 then
                        v9 = u1834
                        return false, false, a3.Unit, true, "Normal", v9
                    else
                        v5 = a15.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)
                        Unit = a3.Unit
                        u170 = multE(1, a6, a15, a20)
                        Unit_3 = a3.Unit
                        u173 = v1
                        u174 = nil
                        u175 = nil

                        function dbgLos() -- Line: 201; upvalues: a6 (val), a1 (val), Unit (val)
                            local v1 = RaycastParams.new()
                            v1.IncludeInstances = {a6}
                            local v2 = workspace:Raycast(a1 + Unit * 250, -Unit * 250, v1)

                            return v2 and (v2.Position - a1).Magnitude * 280.112 or -1
                        end

                        v10 = math.deg((math.acos(-(a7:Dot(Unit_3)))))

                        math.acos(-(a7:Dot(Unit_3)))

                        dispatch = if a15.Name == "HEAT" then 19 else 18
                    end
                elseif dispatch < 27 then
                    if dispatch < 22 then
                        if dispatch < 20 then
                            if dispatch < 19 then
                                v11 = false
                                dispatch = if a15.Name ~= "ATGM" then 20 else 19
                            else
                                v11 = not a20:GetAttribute("Kinetic")
                                dispatch = 20
                            end
                        elseif dispatch < 21 then
                            Value = a15.RicochetAngle.Value
                            dispatch = if not v11 then 22 else 21
                        else
                            Value = math.max(Value, 85)
                            dispatch = 22
                        end
                    elseif dispatch < 24 then
                        if dispatch < 23 then
                            function reportPen(a1_2, a2)
                                -- Line: 214
                                -- upvalues: dbgLos (val), u174 (ref), a1 (val), u175 (ref), a7 (val), Unit (val)
                                -- upvalues: a15 (val), a6 (val), u173 (val), u170 (ref), Value (ref)
                                if not workspace:GetAttribute("PenDebug") then
                                    return
                                end

                                local v1 = dbgLos()
                                local v2 = u174 and (u174 - a1).Magnitude * 280.112 or v1
                                local v3 = u175 and (a1 - u175).Magnitude * 280.112 or -1
                                local v4 = math.deg((math.acos((math.clamp(-a7:Dot(Unit), -1, 1)))))

                                print(string.format("[PenDebug]   contact %s | %s | penIn %.1f | LOS %.1fmm | norm %.1fmm | rawLOS %.1fmm | mult %.2f | angle %.1f (gate %.1f) | %s (left %.1f)", a15.Name, a6.Name, u173, v2, v3, v1, u170, v4, Value, a1_2, a2 or 0))
                            end

                            dispatch = if a6.Name ~= "Horizontal Drive" then 25 else 23
                        else
                            dispatch = if a6:GetAttribute("NotRing") == true then 25 else 24
                        end
                    elseif dispatch < 25 then
                        v12 = Ray.new(a1 - a7 * 1, a7 * 1)
                        dispatch = 28
                    elseif dispatch < 26 then
                        dispatch = if a6.Name ~= "Turret Ring" then 27 else 26
                    else
                        v12 = Ray.new(a1 - a7 * 1.5, a7 * 1.5)
                        dispatch = 28
                    end
                elseif dispatch < 31 then
                    if dispatch < 29 then
                        if dispatch < 28 then
                            v12 = Ray.new(a1 - a7 * 3 * u170, a7 * 3 * u170)
                            dispatch = 28
                        else
                            v13 = RaycastParams.new()
                            v13.IncludeInstances = {a6}
                            v14 = workspace:Raycast(v12.Origin, v12.Direction, v13)
                            Instance_2 = v14
                            dispatch = if not Instance_2 then 30 else 29
                        end
                    elseif dispatch < 30 then
                        Instance_2 = v14.Instance
                        dispatch = 30
                    else
                        Position = v14
                        dispatch = if not Position then 32 else 31
                    end
                elseif dispatch < 33 then
                    if dispatch < 32 then
                        Position = v14.Position
                        dispatch = 32
                    else
                        u175 = Position
                        dispatch = if not v14 then 34 else 33
                    end
                elseif dispatch < 34 then
                    Normal = v14.Normal
                    dispatch = 34
                elseif dispatch < 35 then
                    dispatch = if not u175 then 36 else 35
                else
                    a20:SetAttribute("penLastHit", u175)

                    dispatch = 37
                end
            elseif dispatch < 54 then
                if dispatch < 45 then
                    if dispatch < 40 then
                        if dispatch < 38 then
                            if dispatch < 37 then
                                reportPen("ENGINE-BAILED (back-probe miss)", 0)

                                v20 = u1834

                                return false, false, Unit_3.Unit, true, "Normal", v20
                            else
                                v14 = 3
                                dispatch = if a15.Name == "APDS" then 39 else 38
                            end
                        elseif dispatch < 39 then
                            dispatch = if a15.Name ~= "APFSDS" then 40 else 39
                        else
                            v14 = 6
                            dispatch = 43
                        end
                    elseif dispatch < 42 then
                        dispatch = if dispatch < 41 then
                            if a15.Name == "HEAT" then 42 else 41
                        else
                            if a15.Name ~= "ATGM" then 43 else 42
                    elseif dispatch < 43 then
                        v14 = 7
                        dispatch = 43
                    else
                        dispatch = if dispatch < 44 then
                            if v4 then 55 else 44
                        else
                            if (a1 - u175).Magnitude < 0.00166 then 46 else 45
                    end
                elseif dispatch < 49 then
                    if dispatch < 47 then
                        if dispatch < 46 then
                            dispatch = if not (a5 / v14 / 280.112
                                <= (a1 - u175).Magnitude / u170) then
                                55
                            else
                                46
                        else
                            Value_5 = a15.RicochetAngle.Value
                            dispatch = if a15.Name == "HEAT" then 55 else 47
                        end
                    elseif dispatch < 48 then
                        dispatch = if a15.Name == "ATGM" then 55 else 48
                    else
                        math.acos((Unit_3:Dot(-a7)))

                        v16 = (u175 - a1).Magnitude * 280.112 / u170
                        v17 = math.max(a15.Penetration.Value, 1)
                        dispatch = if a15.Name ~= "APFSDS" then 53 else 49
                    end
                elseif dispatch < 51 then
                    if dispatch < 50 then
                        Penetration60 = a15:FindFirstChild("Penetration60")
                        dispatch = if not Penetration60 then 51 else 50
                    else
                        v19 = Penetration60.Value * 2 / v17
                        dispatch = if v19 then 52 else 51
                    end
                elseif dispatch < 52 then
                    v19 = 1
                    dispatch = 52
                else
                    if dispatch < 53 then
                        v18 = v10 * 0.3
                        v21 = 1 + v18 / 60 * (v19 - 1)
                        v15 = (1
                            + (math.min(v16 / math.cos((math.rad(v18))) / v17, 1))
                                * (v21 - 1))
                            ^ -1
                    else
                        v19 = math.sin((math.rad(Value_5)))
                        v15 = ((math.min(v16 / math.cos((math.rad(v10))) / v17, 1))
                            * (v19 - 1)
                            + 1)
                            ^ -1
                    end

                    dispatch = 54
                end
            elseif dispatch < 63 then
                if dispatch < 58 then
                    if dispatch < 56 then
                        if dispatch < 55 then
                            Unit_3 = (math.sqrt(1 - v15 ^ 2 * (1 - (-(a7:Dot(Unit_3))) ^ 2)))
                                * -a7
                                + v15 * (Unit_3 - -a7:Dot(Unit_3) * -a7)
                            dispatch = 55
                        else
                            dispatch = if a6.Name ~= "Horizontal Drive" then 58 else 56
                        end
                    elseif dispatch < 57 then
                        dispatch = if a6:GetAttribute("NotRing") == true then 58 else 57
                    else
                        v15 = Ray.new(a1 + Unit_3 * 1, -Unit_3 * 1)
                        dispatch = 61
                    end
                elseif dispatch < 60 then
                    if dispatch < 59 then
                        dispatch = if a6.Name ~= "Turret Ring" then 60 else 59
                    else
                        v15 = Ray.new(a1 + Unit_3 * 1.5, -Unit_3 * 1.5)
                        dispatch = 61
                    end
                elseif dispatch < 61 then
                    v15 = Ray.new(a1 + Unit_3 * 3 * u170, -Unit_3 * 3 * u170)
                    dispatch = 61
                elseif dispatch < 62 then
                    v4 = RaycastParams.new()
                    v4.IncludeInstances = {a6}
                    v16 = workspace:Raycast(v15.Origin, v15.Direction, v4)
                    Instance_3 = v16
                    dispatch = if not Instance_3 then 63 else 62
                else
                    Instance_3 = v16.Instance
                    dispatch = 63
                end
            elseif dispatch < 68 then
                if dispatch < 65 then
                    if dispatch < 64 then
                        Position_2 = v16
                        dispatch = if not Position_2 then 65 else 64
                    else
                        Position_2 = v16.Position
                        dispatch = 65
                    end
                elseif dispatch < 66 then
                    u174 = Position_2
                    dispatch = if not v16 then 67 else 66
                elseif dispatch < 67 then
                    Normal_2 = v16.Normal
                    dispatch = 67
                else
                    dispatch = if not Instance_3 then 77 else 68
                end
            elseif dispatch < 70 then
                dispatch = if dispatch < 69 then
                    if not Instance_2 then 77 else 69
                else
                    if not u174 then 77 else 70
            elseif dispatch < 71 then
                dispatch = if not u175 then 77 else 71
            elseif dispatch < 72 then
                Magnitude_2 = (u174 - a1).Magnitude
                Magnitude_3 = (a1 - u175).Magnitude
                dispatch = if not (Magnitude_2 < Magnitude_3) then 77 else 72
            else
                Magnitude_4 = v15.Direction.Magnitude
                v20 = workspace:Raycast(a1 + Unit * Magnitude_4, -Unit * Magnitude_4, v4)
                dispatch = if not v20 then 74 else 73
            end
        elseif dispatch < 110 then
            if dispatch < 91 then
                if dispatch < 82 then
                    if dispatch < 77 then
                        if dispatch < 75 then
                            Magnitude_5 = if dispatch < 74 then
                                (v20.Position - a1).Magnitude
                            else
                                Magnitude_4
                            dispatch = 75
                        elseif dispatch < 76 then
                            v21 = math.min(Magnitude_3, Magnitude_5)
                            dispatch = if not (Magnitude_2 < v21) then 77 else 76
                        else
                            u174 = a1 + Unit_3.Unit * v21
                            dispatch = 77
                        end
                    elseif dispatch < 79 then
                        if not (dispatch < 78) then
                            reportPen("ENGINE-BAILED (entry-probe miss)", 0)

                            v23 = u1834

                            return false, false, Unit_3.Unit, true, "Normal", v23
                        end

                        dispatch = if u174 then 79 else 78
                    elseif dispatch < 80 then
                        dispatch = if not (0 < v1 / 280.112 * u170 - (u174 - a1).Magnitude) then
                            83
                        else
                            80
                    elseif dispatch < 81 then
                        dispatch = if not (0.005 < (u174 - a1).Magnitude) then 83 else 81
                    else
                        v19 = v1 / 280.112 * u170
                        dispatch = if not ((u174 - a1).Magnitude < v19) then 83 else 82
                    end
                elseif dispatch < 86 then
                    if dispatch < 84 then
                        dispatch = if dispatch < 83 then
                            if v10 <= Value then 85 else 83
                        else
                            if not (0.005 < (a1 - u175).Magnitude) then 148 else 84
                    elseif dispatch < 85 then
                        v19 = a5 / v14 / 280.112
                        dispatch = if not ((a1 - u175).Magnitude / u170 < v19) then 148 else 85
                    else
                        dispatch = if a12 ~= false then 88 else 86
                    end
                else
                    dispatch = if dispatch < 88 then
                        if dispatch < 87 then if not a6:GetAttribute("Owner") then 88 else 87 else 88
                    else
                        if dispatch < 89 then
                            if not ((a1 - u175).Magnitude < 0.005) then 90 else 89
                        else
                            if dispatch < 90 then
                                if a5 / v14 / 280.112 < (a1 - u175).Magnitude then 93 else 90
                            else
                                if not (0 < v1 / 280.112 * u170 - (u174 - a1).Magnitude) then
                                    92
                                else
                                    91
                end
            elseif dispatch < 100 then
                if dispatch < 95 then
                    if dispatch < 93 then
                        dispatch = if dispatch < 92 then
                            if 0.005 < (u174 - a1).Magnitude then 93 else 92
                        else
                            if not a20:GetAttribute("Kinetic") then 94 else 93
                    elseif dispatch < 94 then
                        v1 = v1 - (u174 - a1).Magnitude * 280.112 / u170
                        a20:SetAttribute("penLastHit", u174)

                        dispatch = 99
                    else
                        dispatch = if a20:GetAttribute("Kinetic") then 96 else 95
                    end
                elseif dispatch < 97 then
                    if dispatch < 96 then
                        v1 = math.clamp(v1 - (a1 - u175).Magnitude / 0.00357, a5 / v14, 9999)
                        dispatch = 96
                    else
                        dispatch = if a15.Name == "HEAT" then 98 else 97
                    end
                elseif dispatch < 98 then
                    dispatch = if a15.Name ~= "ATGM" then 99 else 98
                elseif dispatch < 99 then
                    v1 = math.clamp(v1, 0, a15.Penetration.Value)
                    dispatch = 99
                else
                    v6 = math.clamp(v5 * v1 / Value_2, 1, v5)
                    v17 = math.clamp(v1 / math.max(Value_2, 1), 0, 1)
                    v15 = v17 + 0.5
                    dispatch = if not v11 then 101 else 100
                end
            elseif dispatch < 105 then
                if dispatch < 102 then
                    v19 = if dispatch < 101 then
                        math.floor((math.clamp(((a5 / 30) ^ 2 + 13) * v15, 10, 10000)))
                    else
                        math.floor((math.clamp((u174 - a1).Magnitude / u170 / 0.19607843137254902 * (a5 / 20) ^ 2 * v15 + 5, 20, 10000)))
                    dispatch = 102
                elseif dispatch < 103 then
                    v15 = 1
                    dispatch = if a15.Name == "AP" then 104 else 103
                elseif dispatch < 104 then
                    dispatch = if a15.Name ~= "APHE" then 105 else 104
                else
                    v15 = (a5 * 0.24) ^ 1.11
                    dispatch = 115
                end
            elseif not (dispatch < 107) then
                dispatch = if dispatch < 108 then
                    if a15.Name == "APFSDS" then 111 else 108
                else
                    if dispatch < 109 then
                        if v11 then 112 else 109
                    else
                        if a15.Name == "ATGM" then 111 else 110
            elseif dispatch < 106 then
                dispatch = if a15.Name ~= "APDS" then 107 else 106
            else
                v15 = (a5 * 0.21) ^ 1.11
                dispatch = 115
            end
        elseif dispatch < 142 then
            if dispatch < 119 then
                if dispatch < 114 then
                    if not (dispatch < 112) then
                        dispatch = if dispatch < 113 then
                            if a15.Name == "HEAT" then 114 else 113
                        else
                            if a15.Name ~= "ATGM" then 115 else 114
                    elseif dispatch < 111 then
                        dispatch = if a15.Name ~= "HEAT" then 112 else 111
                    else
                        v15 = (a5 * 0.18) ^ 1.11
                        dispatch = 115
                    end
                elseif dispatch < 116 then
                    if dispatch < 115 then
                        v15 = (a5 * 0.1) ^ 1.11
                        dispatch = 115
                    else
                        v15 = v15 * (math.clamp(v10, 0, 90) * 0.5 / 90 + 1)
                        dispatch = if v11 then 117 else 116
                    end
                elseif dispatch < 117 then
                    v15 = v15 * math.clamp((700 / math.max(v6, 1)) ^ 0.4, 0.65, 1.5)
                    dispatch = 117
                elseif dispatch < 118 then
                    v15 = math.min(v15, 90)
                    v20 = (a5 / 20) ^ 2
                    dispatch = if not v11 then 119 else 118
                else
                    v22 = 0.2
                    dispatch = 120
                end
            elseif dispatch < 123 then
                if dispatch < 121 then
                    if dispatch < 120 then
                        v22 = 0.08
                        dispatch = 120
                    else
                        v13 = v20 + v1 * v22
                        dispatch = if not workspace:GetAttribute("PenDebug") then 122 else 121
                    end
                elseif dispatch < 122 then
                    print(string.format("[PenDebug]   spall %s x%d | cone=%.1fdeg | fragPen=%.1f | penLeft=%.1f (res %.2f) | spd=%.0f | angle=%.1f", a15.Name, v19, v15, v13, v1, v17, v6, v10))

                    dispatch = 122
                else
                    dispatch = if not a6:GetAttribute("Owner") then 147 else 123
                end
            elseif dispatch < 125 then
                if dispatch < 124 then
                    Name = workspace.VehiclesGarage:FindFirstChild("Chassis" .. (a6:GetAttribute("Owner"))).Name
                    dispatch = if u1834[Name] then 125 else 124
                else
                    u1834[Name] = {a9, a10, a11, a10}
                    u1834[Name].dmg = {}
                    dispatch = 125
                end
            elseif dispatch < 130 then
                v17 = RaycastParams.new()
                u1549 = RaycastParams.new()
                u1550 = {}
                local dispatchExit = nil

                for k6, i5 in pairs(workspace.VehiclesSim:GetChildren()) do
                    local dispatch2 = 126

                    while true do
                        if not (dispatch2 < 127) then
                            if not (dispatch2 < 128) then
                                table.insert(u1550, i5)
                                break
                            end

                            if i5:IsA("Actor") then
                                break
                            else
                                dispatch2 = 128
                            end
                        elseif not i5:IsA("Model") then
                            break
                        else
                            dispatch2 = 127
                        end
                    end

                    if dispatchExit then
                        break
                    end
                end

                dispatch = 130
            elseif dispatch < 141 then
                u1802 = {}

                function resetIgnore2() -- Line: 394; upvalues: u1802 (val), a13 (val), u1550 (val)
                    table.clear(u1802)

                    u1802[1] = workspace.Projectiles
                    u1802[2] = workspace.VehiclesGarage

                    table.move(a13, 1, #a13, 3, u1802)
                    table.move(u1550, 1, #u1550, #u1802 + 1, u1802)
                end

                function calculateThickness(a1, a2, a3, a4, a5, a6_2, a7, a8, a9, a10, a11, a12, a13, a14, a15)
                    -- Line: 402
                    -- upvalues: u1834 (ref), Name (val), yupppp (upval), a20 (val), a6 (val), multE (upval)
                    -- upvalues: penSim (upval), u1549 (val), calculateThickness (val)
                    if not a5 then
                        return
                    end

                    local v1 = u1834[Name]
                    v1.dmg = yupppp(a1, a2, a3, a4, a5, a6_2, a7, a8, u1834[Name].dmg, a10.Name, a20)

                    table.insert(a15, a5)

                    v1 = a6 and multE(1, a5, a10, a20) or 1
                    local v2, v3 = penSim(a2, a11, a5, (a12 - a13) * v1, a14)

                    if v2 then
                        u1549.ExcludeInstances = a15
                        local v4 = workspace:Raycast(v3 - a11 * 0.2, a11 * 20, u1549)
                        local Instance_2 = v4 and v4.Instance

                        calculateThickness(a1, v4 and v4.Position or v3 - a11 * 0.2 + a11 * 20, a3, a4, Instance_2, a6_2, a7, a8, a9, a10, a11, a12, a13 + v2 / v1, a14, a15)
                    end
                end

                v24 = v19
                local dispatchExit2 = nil

                for i6 = 1, v24 do
                    local dispatch3 = 131

                    while true do
                        if dispatch3 < 135 then
                            if dispatch3 < 133 then
                                if dispatch3 < 132 then
                                    resetIgnore2()

                                    v25 = math.rad(((math.random()) * 2 - 1) * v15)
                                    v26 = math.rad(((math.random()) * 2 - 1) * 180)
                                    v27 = (CFrame.new(Vector3.new(0, 0, 0), Unit_3))
                                        * CFrame.Angles(0, 0, v26)
                                        * CFrame.Angles(0, v25, 0).LookVector
                                    v17.ExcludeInstances = u1802
                                    v26 = workspace:Raycast(u174 - v27 * 0.2, v27 * 30, v17)
                                    Instance_4 = v26
                                    dispatch3 = if not Instance_4 then 133 else 132
                                else
                                    Instance_4 = v26.Instance
                                    dispatch3 = 133
                                end
                            elseif dispatch3 < 134 then
                                dispatch3 = if not v26 then 135 else 134
                            else
                                Position_3 = v26.Position
                                dispatch3 = if Position_3 then 136 else 135
                            end
                        elseif dispatch3 < 137 then
                            if dispatch3 < 136 then
                                Position_3 = u174 - v27 * 0.2 + v27 * 30
                                dispatch3 = 136
                            else
                                dispatch3 = if not v26 then 138 else 137
                            end
                        elseif dispatch3 < 138 then
                            Normal_3 = v26.Normal
                            dispatch3 = 138
                        else
                            if not (dispatch3 < 139) then
                                calculateThickness(v28, Position_3, v29, v6, Instance_4, v30, v31, v2, u1834[Name].dmg, a15, v27, v13, v26, a13, u1802)
                                break
                            end

                            v28 = u174
                            v26 = (u175 - Position_3).Magnitude ^ 2

                            if not Instance_4 then
                                break
                            else
                                dispatch3 = 139
                            end
                        end
                    end

                    if dispatchExit2 then
                        break
                    end
                end

                if not dispatchExit2 then end

                dispatch = 141
            else
                dmg = u1834[Name].dmg
                v24 = 0
                dispatch = if not dmg then 145 else 142
            end
        elseif dispatch < 153 then
            if dispatch < 148 then
                if not (dispatch < 146) then
                    if not (dispatch < 147) then
                        reportPen("PENETRATED", v1)

                        v24 = u1834

                        return v1, a1, Unit_3, true, "Normal", v24
                    end

                    doHLNOW(v2, u1834[Name].dmg)

                    dispatch = 147
                elseif dispatch < 145 then
                    _next = next
                    v25 = dmg
                    v26 = nil
                    local dispatchExit3 = nil

                    for k7, i7 in _next, v25, v26 do
                        local dispatch4 = 143

                        while true do
                            v24 = v24 + 1
                            break
                        end

                        if dispatchExit3 then
                            break
                        end
                    end

                    if not dispatchExit3 then end

                    dispatch = 145
                else
                    dispatch = if not (v24 > 0) then 147 else 146
                end
            elseif dispatch < 150 then
                dispatch = if dispatch < 149 then
                    if (a1 - u175).Magnitude < 0.005 then 150 else 149
                else
                    if not (a5 / v14 / 280.112 <= (a1 - u175).Magnitude) then 162 else 150
            elseif dispatch < 151 then
                dispatch = if not (Value < v10) then 162 else 151
            elseif dispatch < 152 then
                v1 = v1 / 1.3
                a20:SetAttribute("penLastHit", a1)

                v19 = randomVectorInCone(Unit - 5 * Unit:Dot(a7) * a7, 0.01884955592153876)
                dispatch = if not a6:GetAttribute("Owner") then 161 else 152
            else
                v20 = {workspace.Projectiles, workspace.VehiclesGarage, a6}
                v21 = RaycastParams.new()
                v21.ExcludeInstances = v20
                v20 = workspace:Raycast(a1, v19 * 100, v21)
                dispatch = if not v20 then 154 else 153
            end
        elseif dispatch < 158 then
            if dispatch < 155 then
                if dispatch < 154 then
                    Instance_5 = v20.Instance
                    dispatch = 154
                else
                    dispatch = if not v20 then 156 else 155
                end
            elseif dispatch < 156 then
                Position_4 = v20.Position
                dispatch = if Position_4 then 157 else 156
            elseif dispatch < 157 then
                Position_4 = a1 + v19 * 100
                dispatch = 157
            else
                dispatch = if not Position_4 then 159 else 158
            end
        elseif not (dispatch < 160) then
            if not (dispatch < 161) then
                if not (dispatch < 162) then
                    reportPen("STOPPED", 0)

                    v23 = u1834

                    return false, false, Unit_3, true, "Normal", v23
                end

                reportPen("RICOCHET", v1)

                v24 = u1834

                return v1, a1, v19, true, "Ricochet", v24
            end

            Part = Instance.new("Part")
            Part.Shape = Enum.PartType.Cylinder
            Part.Material = Enum.Material.Neon
            Part.Size = Vector3.new(Magnitude_6, 0.1, 0.1)
            Part.BrickColor = BrickColor.new(0, 0, 1)
            Part.CFrame = (CFrame.new(a1, a1 + v19)) * CFrame.Angles(0, 1.5707963267948966, 0)
                * CFrame.new(Magnitude_6 / 2, 0, 0)
            v20 = Instance.new("Highlight", Part)
            v20.FillColor = Part.Color
            v20.OutlineTransparency = 0.7
            v20.FillTransparency = 0.5
            Part.Anchored = true
            Part.CanCollide = false
            Part.CollisionGroup = "1IGNORED"
            Part.Parent = workspace.VehiclesSim

            Part:AddTag("detail")
            Part:AddTag("blueline")
            _G.checkshrapnel()

            dispatch = 161
        elseif dispatch < 159 then
            Magnitude_6 = (Position_4 - a1).Magnitude
            dispatch = if Magnitude_6 then 160 else 159
        else
            Magnitude_6 = 10
            dispatch = 160
        end
    end
end

return v1