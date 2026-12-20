-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.OnHit
-- Decompile time: 138.48 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local CollectionService = game:GetService("CollectionService")
local Debris = game:GetService("Debris")
local KillcamTrace = game.ReplicatedStorage.VehicleModuleScripts:FindFirstChild("KillcamTrace")
local u26 = KillcamTrace

if u26 then
    u26 = require(KillcamTrace)
end

local function sendShot(a1, a2, ...) -- Line: 10
    if typeof(a1) == "Instance" and a1:GetAttribute("OnFoot") == true then
        local OnFootShell = game.ReplicatedStorage:FindFirstChild("OnFootShell")

        if OnFootShell then
            OnFootShell:FireServer(a2.Name, ...)
        end

        return
    end

    a2:FireServer(...)
end

local function encryptWithKey(a1) -- Line: 21
    local v1 = ""

    for k, v in pairs(a1) do
        v1 = v1 .. string.pack("i4i4", k, v)
    end

    return v1
end

local u30 = RaycastParams.new()
local u31 = {}

local function penSim(a1, a2, a3, a4, a5) -- Line: 33; upvalues: u31 (val), u30 (val)
    local v1 = math.max(3.57, a4 / 280.112)
    local v2 = a1 + a2.Unit * v1
    u31[1] = a3
    u30.IncludeInstances = u31
    local v3 = workspace:Raycast(v2, -a2.Unit * v1, u30)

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

local function dictionarySize(a1) -- Line: 50
    local v1 = 0

    if a1 then
        for k, v in next, a1 do
            v1 = v1 + 1
        end
    end

    return v1
end

local u34 = {
    "rbxassetid://5251330328",
    "rbxassetid://5251330417",
    "rbxassetid://5251330555",
    "rbxassetid://5251330645",
    "rbxassetid://5251330732",
}

local function makeHole(a1, a2, a3, a4, a5) -- Line: 62; upvalues: u34 (val)
    local v1 = nil
    local v2 = nil
    local Name = a5.Name

    if Name == "AP" or Name == "APHE" then
        v1 = a4 * 2 / 280.112
        v2 = u34[math.random(#u34)]
    elseif Name == "APDS" or Name == "APFSDS" then
        v1 = a4 / 280.112
        v2 = u34[math.random(#u34)]
    elseif Name == "HEAT" then
        v1 = a4 * 4 / 280.112
        v2 = "rbxassetid://8717994699"
    elseif Name ~= "ATGM" then
        print("moosay")
    else
        v1 = a4 * 4 / 280.112
        v2 = "rbxassetid://8717994699"
    end

    game.ReplicatedStorage.ReplicatorShellMark:FireServer(a1, a1.CFrame:ToObjectSpace((CFrame.new(a2, a2 + a3))), v2, a4, v1, a5)
end

local function makeScratch(a1, a2, a3, a4, a5) -- Line: 85
    local v1 = nil
    local v2 = nil
    local Name = a5.Name

    if Name == "AP" or Name == "APHE" then
        v1 = a4 * 2 / 280.112
        v2 = "rbxassetid://5251330249"
    elseif Name == "APDS" or Name == "APFSDS" then
        v1 = a4 / 280.112
        v2 = "rbxassetid://5251330249"
    elseif Name == "HEAT" then
        v1 = a4 * 4 / 280.112
        v2 = "rbxassetid://8718106460"
    elseif Name ~= "ATGM" then
        print("moosay")
    else
        v1 = a4 * 4 / 280.112
        v2 = "rbxassetid://8718106460"
    end

    game.ReplicatedStorage.ReplicatorShellMark:FireServer(a1, a1.CFrame:ToObjectSpace((CFrame.new(a2, a2 + a3))), v2, a4, v1, a5)
end

local function makePart(a1, a2, a3) -- Line: 107
    debug.profilebegin("makePart")

    local v1 = a2 or Color3.new(1, 0, 0)
    local v2 = Instance.new("Part", workspace.Projectiles)
    v2.Anchored = true
    v2.CollisionGroup = "1IGNORED"
    v2.Size = a3 or Vector3.new(1, 1, 1)
    v2.Color = v1
    v2.Position = a1

    debug.profileend()

    return v2
end

local Damage = require(game.ReplicatedStorage.VehicleModuleScripts.Damage)

local function yupppp(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) -- Line: 123; upvalues: Damage (val)
    debug.profilebegin("yupppp")

    if not a5:GetAttribute("Owner") or not a5:GetAttribute("Health") then
        if Damage.shouldShowNonDamagingSpall() and a5:GetAttribute("Owner") then
            a9 = Damage.Damage(a1, a2, false, 0, a5, a3, a6, a7, a8, a9, a11, a13)
        end
    elseif a10 == "AP" or a10 == "APHE" then
        a9 = Damage.Damage(a1, a2, false, (math.clamp((a3 / 25) ^ 2, 1, 10000)) * math.clamp(a4 / 700, 1, 10) ^ 2, a5, a3, a6, a7, a8, a9, a11, a13)
    elseif a10 == "APDS" or a10 == "APFSDS" or a12:GetAttribute("Kinetic") then
        a9 = Damage.Damage(a1, a2, false, (math.clamp((a3 / 30) ^ 2, 1, 10000)) * math.clamp(a4 / 700, 1, 10) ^ 2, a5, a3, a6, a7, a8, a9, a11, a13)
    elseif a10 == "HEAT" then
        a9 = Damage.Damage(a1, a2, false, math.clamp((a3 / 20) ^ 2, 1, 10000), a5, a3, a6, a7, a8, a9, a11, a13)
    elseif a10 ~= "ATGM" then
        print("moosay")
    else
        a9 = Damage.Damage(a1, a2, false, math.clamp((a3 / 20) ^ 2, 1, 10000), a5, a3, a6, a7, a8, a9, a11, a13)
    end

    debug.profileend()

    return a9
end

local v1 = {}
local MultModule = require(game.ReplicatedStorage.MultModule)

local function randomVectorInCone(a1, a2) -- Line: 147
    local v1 = Vector3.new(math.random() - 0.5, math.random() - 0.5, (math.random()) - 0.5)
    local v2 = v1 - v1:Dot(a1) * a1

    return (a1 * math.cos(a2) + v2.Unit * math.sin(a2)).Unit
end

local function addRandomSpread(a1, a2) -- Line: 154; upvalues: randomVectorInCone (val)
    return (randomVectorInCone(a1, a2 * 3.141592653589793))
end

local function multE(a1, a2, a3, a4) -- Line: 161; upvalues: MultModule (val)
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

local function getAPFSDSIndex(a1, a2, a3, a4) -- Line: 186
    local v1 = 1 + a1 / 60 * (a2 - 1)
    return 1 + (math.min(a3 / math.cos((math.rad(a1))) / a4, 1)) * (v1 - 1)
end

local function getOtherIndex(a1, a2, a3, a4) -- Line: 192
    local v1 = math.sin((math.rad(a1)))
    return math.min(a3 / math.cos((math.rad(a2))) / a4, 1) * (v1 - 1) + 1
end

local function playHitSound(a1) -- Line: 198; upvalues: Debris (val)
    debug.profilebegin("playHitSound")

    local CritSound = game.ReplicatedStorage.CritSound
    local v1 = CritSound:Clone()
    v1.Playing = true
    v1.SoundGroup = game.SoundService.Unaffected
    v1.Parent = workspace.Projectiles

    Debris:AddItem(v1, CritSound.TimeLength / CritSound.PlaybackSpeed)
    debug.profileend()
end

function v1.PenArmour(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21)
    -- Line: 209
    -- upvalues: CollectionService (val), multE (val), makeHole (val), yupppp (val), penSim (val), encryptWithKey (val)
    -- upvalues: playHitSound (val), sendShot (val), u26 (val), makeScratch (val), randomVectorInCone (val)
    -- upvalues: LocalPlayer (val), Damage (val), Debris (val)
    local Attribute, Attribute_6, HitCam, Instance_2, Instance_3, Instance_4, Instance_5, Magnitude_2, Magnitude_3,
        Magnitude_4, Magnitude_5, Normal, Normal_2, Normal_3, Penetration60, Position, Position_2, Position_3,
        Position_5, ReplicatorShellHit, Unit, Unit_2, UserId, VP3, Value, Value_2, Value_5, _next, calculateThickness,
        dbgLos, reportPen, resetIgnore2, u1593, u164, u167, u168, u169, u2138, u2596, u2609, u2665, v1, v2, v3, v4,
        v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27,
        v28, v29, v30, v31
    local dispatch = 0

    while true do
        if dispatch < 81 then
            if dispatch < 40 then
                if dispatch < 20 then
                    if dispatch < 10 then
                        if dispatch < 5 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    debug.profilebegin("PenArmour")

                                    v2 = {}
                                    Value_2 = a16.Penetration.Value
                                    v3 = CollectionService:HasTag(a7, "DestructibleObjects")
                                    dispatch = if a16.Name == "HEAT" then 2 else 1
                                else
                                    dispatch = if a16.Name ~= "ATGM" then 15 else 2
                                end
                            elseif dispatch < 3 then
                                dispatch = if a20:GetAttribute("Kinetic") then 11 else 3
                            elseif dispatch < 4 then
                                Attribute = a20:GetAttribute("penLastHit")
                                v5 = not Attribute
                                dispatch = if v5 then 7 else 4
                            else
                                dispatch = if a3 == a16.Penetration.Value then 6 else 5
                            end
                        elseif dispatch < 7 then
                            v5 = not (dispatch < 6)
                            dispatch = 7
                        elseif dispatch < 8 then
                            dispatch = if not v5 then 9 else 8
                        elseif dispatch < 9 then
                            Attribute = a2
                            dispatch = 9
                        else
                            v7 = 0.03 * a16.Penetration.Value * 280.112 / a6
                                * math.abs((a2 - Attribute).Magnitude)
                            v6 = a3
                            a3 = math.clamp(a3 - v7, 0, a16.Penetration.Value)
                            dispatch = if not workspace:GetAttribute("PenDebug") then 11 else 10
                        end
                    elseif dispatch < 15 then
                        if dispatch < 12 then
                            if dispatch < 11 then
                                print(string.format("[PenDebug]   standoff %s on %s | first=%s | gap=%.2f studs | charge=%.1fmm | pen %.1f -> %.1f", a16.Name, a7.Name, tostring(v5), (a2 - Attribute).Magnitude, v7, v6, a3))

                                dispatch = 11
                            else
                                dispatch = if a3 ~= 0 then 15 else 12
                            end
                        elseif dispatch < 13 then
                            dispatch = if not workspace:GetAttribute("PenDebug") then 14 else 13
                        else
                            if not (dispatch < 14) then
                                debug.profileend()
                                return false, false, false, a13, "Normal"
                            end

                            print(string.format("[PenDebug]   JET DEAD (standoff) %s on %s", a16.Name, a7.Name))

                            dispatch = 14
                        end
                    elseif dispatch < 17 then
                        if dispatch < 16 then
                            v4 = a16.ShellSpeed.Value
                                * (workspace:GetAttribute("shellspeedmult") or 1)
                            Unit = a4.Unit
                            u164 = multE(1, a7, a16, a20)
                            Unit_2 = a4.Unit
                            u167 = a3
                            u168 = nil
                            u169 = nil

                            function dbgLos() -- Line: 255; upvalues: a7 (val), a2 (val), Unit (val)
                                local v1 = RaycastParams.new()
                                v1.IncludeInstances = {a7}
                                local v2 = workspace:Raycast(a2 + Unit * 250, -Unit * 250, v1)

                                return v2 and (v2.Position - a2).Magnitude * 280.112 or -1
                            end

                            v8 = math.deg((math.acos(-(a8:Dot(Unit_2)))))

                            math.acos(-(a8:Dot(Unit_2)))

                            dispatch = if a16.Name == "HEAT" then 17 else 16
                        else
                            v9 = false
                            dispatch = if a16.Name ~= "ATGM" then 18 else 17
                        end
                    elseif dispatch < 18 then
                        v9 = not a20:GetAttribute("Kinetic")
                        dispatch = 18
                    elseif dispatch < 19 then
                        Value = a16.RicochetAngle.Value
                        dispatch = if not v9 then 20 else 19
                    else
                        Value = math.max(Value, 85)
                        dispatch = 20
                    end
                elseif dispatch < 30 then
                    if dispatch < 25 then
                        if dispatch < 22 then
                            if dispatch < 21 then
                                function reportPen(a1, a2_2)
                                    -- Line: 268
                                    -- upvalues: dbgLos (val), u168 (ref), a2 (val), u169 (ref), a8 (val), Unit (val)
                                    -- upvalues: a16 (val), a7 (val), u167 (val), u164 (ref), Value (ref)
                                    if not workspace:GetAttribute("PenDebug") then
                                        return
                                    end

                                    local v1 = dbgLos()
                                    local v2 = u168 and (u168 - a2).Magnitude * 280.112 or v1
                                    local v3 = u169 and (a2 - u169).Magnitude * 280.112 or -1
                                    local v4 = math.deg((math.acos((math.clamp(-a8:Dot(Unit), -1, 1)))))

                                    print(string.format("[PenDebug]   contact %s | %s | penIn %.1f | LOS %.1fmm | norm %.1fmm | rawLOS %.1fmm | mult %.2f | angle %.1f (gate %.1f) | %s (left %.1f)", a16.Name, a7.Name, u167, v2, v3, v1, u164, v4, Value, a1, a2_2 or 0))
                                end

                                dispatch = if a7.Name ~= "Horizontal Drive" then 23 else 21
                            else
                                dispatch = if a7:GetAttribute("NotRing") == true then 23 else 22
                            end
                        elseif dispatch < 23 then
                            v10 = Ray.new(a2 - a8 * 1, a8 * 1)
                            dispatch = 26
                        elseif dispatch < 24 then
                            dispatch = if a7.Name ~= "Turret Ring" then 25 else 24
                        else
                            v10 = Ray.new(a2 - a8 * 1.5, a8 * 1.5)
                            dispatch = 26
                        end
                    elseif dispatch < 27 then
                        if dispatch < 26 then
                            v10 = Ray.new(a2 - a8 * 3 * u164, a8 * 3 * u164)
                            dispatch = 26
                        else
                            v11 = RaycastParams.new()
                            v11.IncludeInstances = {a7}
                            v12 = workspace:Raycast(v10.Origin, v10.Direction, v11)
                            Instance_2 = v12
                            dispatch = if not Instance_2 then 28 else 27
                        end
                    elseif dispatch < 28 then
                        Instance_2 = v12.Instance
                        dispatch = 28
                    elseif dispatch < 29 then
                        Position_2 = v12
                        dispatch = if not Position_2 then 30 else 29
                    else
                        Position_2 = v12.Position
                        dispatch = 30
                    end
                elseif dispatch < 35 then
                    if dispatch < 32 then
                        if dispatch < 31 then
                            u169 = Position_2
                            Normal = v12
                            dispatch = if not Normal then 32 else 31
                        else
                            Normal = v12.Normal
                            dispatch = 32
                        end
                    elseif dispatch < 33 then
                        dispatch = if not u169 then 34 else 33
                    else
                        if not (dispatch < 34) then
                            reportPen("ENGINE-BAILED (back-probe miss)", 0)
                            debug.profileend()

                            return false, false, false, a13, "Normal"
                        end

                        a20:SetAttribute("penLastHit", u169)

                        dispatch = 35
                    end
                elseif dispatch < 37 then
                    if dispatch < 36 then
                        v12 = 3
                        dispatch = if a16.Name == "APDS" then 37 else 36
                    else
                        dispatch = if a16.Name ~= "APFSDS" then 38 else 37
                    end
                elseif dispatch < 38 then
                    v12 = 6
                    dispatch = 41
                else
                    dispatch = if dispatch < 39 then
                        if a16.Name == "HEAT" then 40 else 39
                    else
                        if a16.Name ~= "ATGM" then 41 else 40
                end
            elseif dispatch < 60 then
                if dispatch < 50 then
                    if dispatch < 45 then
                        if dispatch < 42 then
                            if dispatch < 41 then
                                v12 = 7
                                dispatch = 41
                            else
                                dispatch = if v3 then 53 else 42
                            end
                        elseif dispatch < 43 then
                            dispatch = if (a2 - u169).Magnitude < 0.00166 then 44 else 43
                        elseif dispatch < 44 then
                            dispatch = if not (a6 / v12 / 280.112
                                <= (a2 - u169).Magnitude / u164) then
                                53
                            else
                                44
                        else
                            Value_5 = a16.RicochetAngle.Value
                            dispatch = if a16.Name == "HEAT" then 53 else 45
                        end
                    elseif dispatch < 47 then
                        if dispatch < 46 then
                            dispatch = if a16.Name == "ATGM" then 53 else 46
                        else
                            math.acos((Unit_2:Dot(-a8)))

                            v15 = (u169 - a2).Magnitude * 280.112 / u164
                            v16 = math.max(a16.Penetration.Value, 1)
                            dispatch = if a16.Name ~= "APFSDS" then 51 else 47
                        end
                    elseif dispatch < 48 then
                        Penetration60 = a16:FindFirstChild("Penetration60")
                        dispatch = if not Penetration60 then 49 else 48
                    elseif dispatch < 49 then
                        v18 = Penetration60.Value * 2 / v16
                        dispatch = if v18 then 50 else 49
                    else
                        v18 = 1
                        dispatch = 50
                    end
                elseif dispatch < 55 then
                    if dispatch < 52 then
                        if dispatch < 51 then
                            v17 = v8 * 0.3
                            v20 = 1 + v17 / 60 * (v18 - 1)
                            v14 = (1
                                + (math.min(v15 / math.cos((math.rad(v17))) / v16, 1))
                                    * (v20 - 1))
                                ^ -1
                        else
                            v18 = math.sin((math.rad(Value_5)))
                            v14 = ((math.min(v15 / math.cos((math.rad(v8))) / v16, 1))
                                * (v18 - 1)
                                + 1)
                                ^ -1
                        end

                        dispatch = 52
                    elseif dispatch < 53 then
                        Unit_2 = (math.sqrt(1 - v14 ^ 2 * (1 - (-(a8:Dot(Unit_2))) ^ 2)))
                            * -a8
                            + v14 * (Unit_2 - -a8:Dot(Unit_2) * -a8)
                        dispatch = 53
                    else
                        dispatch = if dispatch < 54 then
                            if a7.Name ~= "Horizontal Drive" then 56 else 54
                        else
                            if a7:GetAttribute("NotRing") == true then 56 else 55
                    end
                elseif dispatch < 57 then
                    if dispatch < 56 then
                        v14 = Ray.new(a2 + Unit_2 * 1, -Unit_2 * 1)
                        dispatch = 59
                    else
                        dispatch = if a7.Name ~= "Turret Ring" then 58 else 57
                    end
                elseif dispatch < 58 then
                    v14 = Ray.new(a2 + Unit_2 * 1.5, -Unit_2 * 1.5)
                    dispatch = 59
                elseif dispatch < 59 then
                    v14 = Ray.new(a2 + Unit_2 * 3 * u164, -Unit_2 * 3 * u164)
                    dispatch = 59
                else
                    v3 = RaycastParams.new()
                    v3.IncludeInstances = {a7}
                    v15 = workspace:Raycast(v14.Origin, v14.Direction, v3)
                    Instance_3 = v15
                    dispatch = if not Instance_3 then 61 else 60
                end
            elseif dispatch < 70 then
                if dispatch < 65 then
                    if dispatch < 62 then
                        if dispatch < 61 then
                            Instance_3 = v15.Instance
                            dispatch = 61
                        else
                            Position_3 = v15
                            dispatch = if not Position_3 then 63 else 62
                        end
                    elseif dispatch < 63 then
                        Position_3 = v15.Position
                        dispatch = 63
                    elseif dispatch < 64 then
                        u168 = Position_3
                        Normal_2 = v15
                        dispatch = if not Normal_2 then 65 else 64
                    else
                        Normal_2 = v15.Normal
                        dispatch = 65
                    end
                elseif dispatch < 67 then
                    dispatch = if dispatch < 66 then
                        if not Instance_3 then 75 else 66
                    else
                        if not Instance_2 then 75 else 67
                elseif dispatch < 68 then
                    dispatch = if not u168 then 75 else 68
                elseif dispatch < 69 then
                    dispatch = if not u169 then 75 else 69
                else
                    Magnitude_2 = (u168 - a2).Magnitude
                    Magnitude_3 = (a2 - u169).Magnitude
                    dispatch = if not (Magnitude_2 < Magnitude_3) then 75 else 70
                end
            elseif dispatch < 75 then
                if dispatch < 72 then
                    if dispatch < 71 then
                        Magnitude_4 = v14.Direction.Magnitude
                        v20 = workspace:Raycast(a2 + Unit * Magnitude_4, -Unit * Magnitude_4, v3)
                        dispatch = if not v20 then 72 else 71
                    else
                        Magnitude_5 = (v20.Position - a2).Magnitude
                        dispatch = 73
                    end
                elseif dispatch < 73 then
                    Magnitude_5 = Magnitude_4
                    dispatch = 73
                elseif dispatch < 74 then
                    v21 = math.min(Magnitude_3, Magnitude_5)
                    dispatch = if not (Magnitude_2 < v21) then 75 else 74
                else
                    u168 = a2 + Unit_2.Unit * v21
                    dispatch = 75
                end
            elseif dispatch < 78 then
                if dispatch < 76 then
                    dispatch = if u168 then 77 else 76
                elseif dispatch < 77 then
                    reportPen("ENGINE-BAILED (entry-probe miss)", 0)
                    debug.profileend()

                    return false, false, false, a13, "Normal"
                else
                    dispatch = if not (0 < a3 / 280.112 * u164 - (u168 - a2).Magnitude) then
                        81
                    else
                        78
                end
            elseif dispatch < 79 then
                dispatch = if not (0.005 < (u168 - a2).Magnitude) then 81 else 79
            elseif dispatch < 80 then
                v18 = a3 / 280.112 * u164
                dispatch = if not ((u168 - a2).Magnitude < v18) then 81 else 80
            else
                dispatch = if v8 <= Value then 83 else 81
            end
        elseif dispatch < 122 then
            if dispatch < 101 then
                if dispatch < 91 then
                    if dispatch < 86 then
                        if dispatch < 83 then
                            if dispatch < 82 then
                                dispatch = if not (0.005 < (a2 - u169).Magnitude) then 153 else 82
                            else
                                v18 = a6 / v12 / 280.112
                                dispatch = if not ((a2 - u169).Magnitude / u164 < v18) then
                                    153
                                else
                                    83
                            end
                        elseif dispatch < 84 then
                            dispatch = if a13 ~= false then 86 else 84
                        elseif dispatch < 85 then
                            dispatch = if not a7:GetAttribute("Owner") then 86 else 85
                        else
                            a13 = true
                            game.ReplicatedStorage.ReplicateDmgInd:FireServer(game.Players:FindFirstChild((a7:GetAttribute("Owner"))), true, a6, (a1:FindFirstChild("HullNode") or a19).Position)

                            dispatch = 86
                        end
                    else
                        dispatch = if dispatch < 88 then
                            if dispatch < 87 then
                                if not ((a2 - u169).Magnitude < 0.005) then 88 else 87
                            else
                                if a6 / v12 / 280.112 < (a2 - u169).Magnitude then 91 else 88
                        else
                            if dispatch < 89 then
                                if not (0 < a3 / 280.112 * u164 - (u168 - a2).Magnitude) then
                                    90
                                else
                                    89
                            else
                                if dispatch < 90 then
                                    if 0.005 < (u168 - a2).Magnitude then 91 else 90
                                else
                                    if not a20:GetAttribute("Kinetic") then 93 else 91
                    end
                elseif dispatch < 96 then
                    if dispatch < 93 then
                        if dispatch < 92 then
                            a3 = a3 - (u168 - a2).Magnitude * 280.112 / u164
                            a20:SetAttribute("penLastHit", u168)

                            dispatch = if a7.Transparency == 1 then 100 else 92
                        else
                            makeHole(a7, a2, a8, a6, a16)
                            makeHole(Instance_3, u168, Normal_2, a6, a16)

                            dispatch = 100
                        end
                    elseif dispatch < 94 then
                        dispatch = if a20:GetAttribute("Kinetic") then 95 else 94
                    elseif dispatch < 95 then
                        a3 = math.clamp(a3 - (a2 - u169).Magnitude / 0.00357, a6 / v12, 9999)
                        dispatch = 95
                    else
                        dispatch = if a16.Name == "HEAT" then 97 else 96
                    end
                elseif dispatch < 98 then
                    if dispatch < 97 then
                        dispatch = if a16.Name ~= "ATGM" then 98 else 97
                    else
                        a3 = math.clamp(a3, 0, a16.Penetration.Value)
                        dispatch = 98
                    end
                elseif dispatch < 99 then
                    dispatch = if a7.Transparency == 1 then 100 else 99
                elseif dispatch < 100 then
                    makeHole(a7, a2, a8, a6, a16)
                    makeHole(a7, u169, Normal, a6, a16)

                    dispatch = 100
                else
                    v5 = math.clamp(v4 * a3 / Value_2, 1, v4)
                    v13 = u168 - Unit_2 * 0.005
                    v14 = math.clamp(a3 / math.max(Value_2, 1), 0, 1)
                    v11 = v14 + 0.5
                    dispatch = if not v9 then 102 else 101
                end
            elseif dispatch < 111 then
                if dispatch < 106 then
                    if dispatch < 103 then
                        v18 = if dispatch < 102 then
                            math.floor((math.clamp(((a6 / 30) ^ 2 + 13) * v11, 10, 10000)))
                        else
                            math.floor((math.clamp((u168 - a2).Magnitude / u164 / 0.19607843137254902 * (a6 / 20) ^ 2 * v11 + 5, 20, 10000)))
                        dispatch = 103
                    elseif dispatch < 104 then
                        v11 = 1
                        dispatch = if a16.Name == "AP" then 105 else 104
                    elseif dispatch < 105 then
                        dispatch = if a16.Name ~= "APHE" then 106 else 105
                    else
                        v11 = (a6 * 0.24) ^ 1.11
                        dispatch = 116
                    end
                elseif not (dispatch < 108) then
                    dispatch = if dispatch < 109 then
                        if a16.Name == "APFSDS" then 112 else 109
                    else
                        if dispatch < 110 then
                            if v9 then 113 else 110
                        else
                            if a16.Name == "ATGM" then 112 else 111
                elseif dispatch < 107 then
                    dispatch = if a16.Name ~= "APDS" then 108 else 107
                else
                    v11 = (a6 * 0.21) ^ 1.11
                    dispatch = 116
                end
            elseif dispatch < 116 then
                if dispatch < 113 then
                    if dispatch < 112 then
                        dispatch = if a16.Name ~= "HEAT" then 113 else 112
                    else
                        v11 = (a6 * 0.18) ^ 1.11
                        dispatch = 116
                    end
                elseif dispatch < 114 then
                    dispatch = if a16.Name == "HEAT" then 115 else 114
                elseif dispatch < 115 then
                    dispatch = if a16.Name ~= "ATGM" then 116 else 115
                else
                    v11 = (a6 * 0.1) ^ 1.11
                    dispatch = 116
                end
            elseif dispatch < 119 then
                if dispatch < 117 then
                    v11 = v11 * (math.clamp(v8, 0, 90) * 0.5 / 90 + 1)
                    dispatch = if v9 then 118 else 117
                elseif dispatch < 118 then
                    v11 = v11 * math.clamp((700 / math.max(v5, 1)) ^ 0.4, 0.65, 1.5)
                    dispatch = 118
                else
                    v11 = math.min(v11, 90)
                    v19 = (a6 / 20) ^ 2
                    dispatch = if not v9 then 120 else 119
                end
            elseif dispatch < 120 then
                v21 = 0.2
                dispatch = 121
            elseif dispatch < 121 then
                v21 = 0.08
                dispatch = 121
            else
                v3 = v19 + a3 * v21
                dispatch = if not workspace:GetAttribute("PenDebug") then 123 else 122
            end
        elseif dispatch < 154 then
            if dispatch < 142 then
                if dispatch < 127 then
                    if dispatch < 124 then
                        if dispatch < 123 then
                            print(string.format("[PenDebug]   spall %s x%d | cone=%.1fdeg | fragPen=%.1f | penLeft=%.1f (res %.2f) | spd=%.0f | angle=%.1f", a16.Name, v18, v11, v3, a3, v14, v5, v8))

                            dispatch = 123
                        else
                            v14 = a7:GetAttribute("Owner")
                            dispatch = if not v14 then 127 else 124
                        end
                    elseif dispatch < 125 then
                        v14 = a12
                        dispatch = if not v14 then 127 else 125
                    elseif dispatch < 126 then
                        v14 = a12[1]
                        dispatch = if not v14 then 127 else 126
                    else
                        v14 = workspace.VehiclesSim:FindFirstChild("Chassis" .. (a12[1]:GetAttribute("Owner")))
                        dispatch = 127
                    end
                elseif dispatch < 139 then
                    if dispatch < 128 then
                        dispatch = if not v14 then 152 else 128
                    else
                        v19 = RaycastParams.new()
                        u1593 = RaycastParams.new()
                        u2138 = {}

                        function resetIgnore2() -- Line: 451; upvalues: u2138 (val), a14 (val)
                            table.clear(u2138)

                            u2138[1] = workspace.Projectiles
                            u2138[2] = workspace.Vehicles

                            table.move(a14, 1, #a14, 3, u2138)
                        end

                        function calculateThickness(a1, a2, a3, a4, a5, a6, a7_2, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17)
                            -- Line: 458
                            -- upvalues: yupppp (upval), a20 (val), a21 (val), a7 (val), multE (upval), penSim (upval)
                            -- upvalues: u1593 (val), calculateThickness (val)
                            if not a5 then
                                return
                            end

                            local v1 = yupppp(a1, a2, a3, a4, a5, a6, a7_2, a8, a9, a10.Name, a17, a20, a21)
                            table.insert(a15, a5)

                            local v2 = a7 and multE(1, a5, a10, a20) or 1
                            local v3, v4 = penSim(a2, a11, a5, (a12 - a13) * v2, a14)

                            if v3 then
                                u1593.ExcludeInstances = a15
                                local v5 = workspace:Raycast(v4 - a11 * 0.2, a11 * 20, u1593)
                                local Instance_2 = v5 and v5.Instance

                                calculateThickness(a1, v5 and v5.Position or v4 - a11 * 0.2 + a11 * 20, a3, a4, Instance_2, a6, a7_2, a8, v1, a10, a11, a12, a13 + v3 / v2, a14, a15, a16, a17)
                            end
                        end

                        v24 = v18
                        local dispatchExit = nil

                        for n = 1, v24 do
                            local dispatch2 = 129

                            while true do
                                if dispatch2 < 133 then
                                    if dispatch2 < 131 then
                                        if dispatch2 < 130 then
                                            table.clear(u2138)

                                            u2138[1] = workspace.Projectiles
                                            u2138[2] = workspace.Vehicles

                                            table.move(a14, 1, #a14, 3, u2138)

                                            v27 = math.rad(((math.random()) * 2 - 1) * v11)
                                            v28 = math.rad(((math.random()) * 2 - 1) * 180)
                                            v29 = (CFrame.new(Vector3.new(0, 0, 0), Unit_2))
                                                * CFrame.Angles(0, 0, v28)
                                                * CFrame.Angles(0, v27, 0).LookVector
                                            v19.ExcludeInstances = u2138
                                            v28 = workspace:Raycast(u168 - v29 * 0.2, v29 * 30, v19)
                                            Instance_4 = v28
                                            dispatch2 = if not Instance_4 then 131 else 130
                                        else
                                            Instance_4 = v28.Instance
                                            dispatch2 = 131
                                        end
                                    elseif dispatch2 < 132 then
                                        dispatch2 = if not v28 then 133 else 132
                                    else
                                        Position_5 = v28.Position
                                        dispatch2 = if Position_5 then 134 else 133
                                    end
                                elseif dispatch2 < 135 then
                                    if dispatch2 < 134 then
                                        Position_5 = u168 - v29 * 0.2 + v29 * 30
                                        dispatch2 = 134
                                    else
                                        dispatch2 = if not v28 then 136 else 135
                                    end
                                elseif dispatch2 < 136 then
                                    Normal_3 = v28.Normal
                                    dispatch2 = 136
                                else
                                    if not (dispatch2 < 137) then
                                        calculateThickness(v30, Position_5, a6, v5, Instance_4, a10, a11, a12, v2, a16, v29, v3, v28, a14, u2138, a2, v14)
                                        break
                                    end

                                    v30 = u168
                                    v28 = (u169 - Position_5).Magnitude ^ 2

                                    if not Instance_4 then
                                        break
                                    else
                                        dispatch2 = 137
                                    end
                                end
                            end

                            if dispatchExit then
                                break
                            end
                        end

                        if not dispatchExit then end

                        dispatch = 139
                    end
                elseif dispatch < 140 then
                    v22 = game.Players:FindFirstChild((a12[1]:GetAttribute("Owner")))
                    dispatch = if not v14.HullNode:GetAttribute("Server") then 141 else 140
                elseif dispatch < 141 then
                    UserId = 1
                    dispatch = 143
                else
                    UserId = v22
                    dispatch = if not UserId then 143 else 142
                end
            elseif dispatch < 149 then
                if dispatch < 144 then
                    if dispatch < 143 then
                        UserId = v22.UserId
                        dispatch = 143
                    else
                        v24 = 0
                        dispatch = if not v2 then 147 else 144
                    end
                elseif dispatch < 147 then
                    _next = next
                    v26 = v2
                    v27 = nil
                    local dispatchExit2 = nil

                    for k4, m in _next, v26, v27 do
                        local dispatch3 = 145

                        while true do
                            v24 = v24 + 1
                            break
                        end

                        if dispatchExit2 then
                            break
                        end
                    end

                    if not dispatchExit2 then end

                    dispatch = 147
                else
                    dispatch = if dispatch < 148 then
                        if not (v24 > 0) then 152 else 148
                    else
                        if not UserId then 152 else 149
                end
            elseif dispatch < 151 then
                if dispatch < 150 then
                    v22 = math.random()
                    v24 = UserId * 5769 * v22
                        * (#v14.HullStr.Value + #v14.TurretStr.Value
                            + #v14.GunStr.Value)
                        + math.floor(a2.Magnitude + 0.5) % 321
                    v25 = encryptWithKey(v2, 77020)

                    playHitSound("Crit")

                    v26 = sendShot
                    ReplicatorShellHit = game.ReplicatedStorage.ReplicatorShellHit
                    v31 = u26
                    dispatch = if not v31 then 151 else 150
                else
                    v31 = u26.packet(a20, a12[1], a2, Unit)
                    dispatch = 151
                end
            elseif dispatch < 152 then
                v26(a19, ReplicatorShellHit, v24, v22, a19, v25, nil, nil, a12, a16, a2, nil, a18, a6, nil, Unit, v31)

                dispatch = 152
            elseif dispatch < 153 then
                reportPen("PENETRATED", a3)
                debug.profileend()

                return a3, a2, Unit_2, a13, "Normal"
            else
                dispatch = if a13 ~= false then 156 else 154
            end
        elseif dispatch < 164 then
            if dispatch < 159 then
                if dispatch < 156 then
                    if dispatch < 155 then
                        dispatch = if not a7:GetAttribute("Owner") then 156 else 155
                    else
                        a13 = true
                        game.ReplicatedStorage.ReplicateDmgInd:FireServer(game.Players:FindFirstChild((a7:GetAttribute("Owner"))), false, a6, (a1:FindFirstChild("HullNode") or a19).Position)

                        dispatch = 156
                    end
                elseif dispatch < 157 then
                    makeScratch(a7, a2, a8, a6, a16)

                    dispatch = if (a2 - u169).Magnitude < 0.005 then 158 else 157
                else
                    dispatch = if dispatch < 158 then
                        if not (a6 / v12 / 280.112 <= (a2 - u169).Magnitude) then 174 else 158
                    else
                        if not (Value < v8) then 174 else 159
                end
            elseif dispatch < 161 then
                if dispatch < 160 then
                    v1 = a3 / 1.3
                    a20:SetAttribute("penLastHit", a2)

                    u2596 = randomVectorInCone(Unit - 5 * Unit:Dot(a8) * a8, 0.01884955592153876)
                    Attribute_6 = a7:GetAttribute("Owner")
                    dispatch = if not Attribute_6 then 173 else 160
                else
                    u2609 = workspace.VehiclesSim:FindFirstChild("Chassis" .. Attribute_6)
                    HitCam = LocalPlayer.PlayerGui:FindFirstChild("HitCam")
                    VP3 = HitCam
                    dispatch = if not VP3 then 162 else 161
                end
            elseif dispatch < 162 then
                VP3 = HitCam:FindFirstChild("VP3")
                dispatch = 162
            else
                dispatch = if dispatch < 163 then
                    if not u2609 then 173 else 163
                else
                    if not VP3 then 173 else 164
            end
        elseif dispatch < 169 then
            if dispatch < 166 then
                if dispatch < 165 then
                    v21 = {
                        workspace.Projectiles,
                        workspace.Vehicles["Chassis" .. Attribute_6],
                        a7,
                    }
                    v23 = RaycastParams.new()
                    v23.ExcludeInstances = v21
                    v21 = workspace:Raycast(a2, u2596 * 100, v23)
                    dispatch = if not v21 then 166 else 165
                else
                    Instance_5 = v21.Instance
                    dispatch = 166
                end
            elseif dispatch < 167 then
                dispatch = if not v21 then 168 else 167
            elseif dispatch < 168 then
                Position = v21.Position
                dispatch = if Position then 169 else 168
            else
                Position = a2 + u2596 * 100
                dispatch = 169
            end
        elseif not (dispatch < 172) then
            if not (dispatch < 173) then
                if not (dispatch < 174) then
                    reportPen("STOPPED", 0)
                    debug.profileend()

                    return false, false, false, a13, "Normal"
                end

                reportPen("RICOCHET", v1)
                debug.profileend()

                return v1, a2, u2596, a13, "Ricochet"
            end

            task.spawn(function()
                -- Line: 546
                -- upvalues: Damage (upval), a2 (val), u2596 (val), u2665 (val), a6 (val), Position (val), u2609 (val)
                -- upvalues: Debris (upval), VP3 (val), a21 (val)
                local v1 = Damage.createShrapVis(a2, u2596, u2665, a6, BrickColor.new(0, 0, 1), Position or a2 + u2596 * 10, u2609, Debris, VP3, false, a21)

                if a21 and v1 then
                    Damage.ricoVisByShot[a21] = v1
                end
            end)

            dispatch = 173
        elseif dispatch < 170 then
            dispatch = if not Position then 171 else 170
        elseif dispatch < 171 then
            u2665 = math.min((Position - a2).Magnitude, 10)
            dispatch = if u2665 then 172 else 171
        else
            u2665 = 10
            dispatch = 172
        end
    end
end

return v1