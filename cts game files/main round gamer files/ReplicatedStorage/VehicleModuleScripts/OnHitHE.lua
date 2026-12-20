-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.OnHitHE
-- Decompile time: 31.39 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
game:GetService("PhysicsService")

local crewtbl = require(game.ReplicatedStorage:WaitForChild("crewtbl"))
local Debris = game:GetService("Debris")
local KillcamTrace = game.ReplicatedStorage.VehicleModuleScripts:FindFirstChild("KillcamTrace")
local u34 = KillcamTrace

if u34 then
    u34 = require(KillcamTrace)
end

local u37 = RaycastParams.new()
local u39 = RaycastParams.new()

local function encryptWithKey(a1) -- Line: 11
    local v1 = ""

    for k, v in pairs(a1) do
        v1 = v1 .. string.pack("i4i4", k, v)
    end

    return v1
end

local function makePart(a1, a2) -- Line: 20
    debug.profilebegin("makePart")

    local Part = Instance.new("Part")
    Part.CollisionGroup = "1IGNORED"
    Part.Anchored = true
    Part.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
    Part.Color = a2
    Part.Position = a1
    Part.Parent = workspace.Projectiles

    debug.profileend()
end

local function dictionarySize(a1) -- Line: 32
    local v1 = 0

    if a1 then
        for k, v in next, a1 do
            v1 = v1 + 1
        end
    end

    return v1
end

local function penSim(a1, a2, a3, a4, a5) -- Line: 42; upvalues: u37 (val)
    local v1 = a1 + a2.Unit * 3
    u37.IncludeInstances = {a3}
    local v2 = workspace:Raycast(v1, -a2.Unit * 3, u37)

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

local function makeHole(a1, a2, a3, a4, a5) -- Line: 57
    game.ReplicatedStorage.ReplicatorShellMark:FireServer(a1, a1.CFrame:ToObjectSpace((CFrame.new(a2, a2 + a3))), "rbxassetid://8717994699", a4, a4 * 2 / 280.112, a5)
end

local function makeScratch(a1, a2, a3, a4, a5) -- Line: 62
    game.ReplicatedStorage.ReplicatorShellMark:FireServer(a1, a1.CFrame:ToObjectSpace((CFrame.new(a2, a2 + a3))), "rbxassetid://64658551", a4, a4 * 8 / 280.112, a5)
end

local v1 = {}
local MultModule = require(game.ReplicatedStorage.MultModule)

local function multE(a1, a2, a3) -- Line: 71; upvalues: MultModule (val)
    if a3 ~= "HEAT" and a3 ~= "HE" and a3 ~= "HESH" and a3 ~= "ATGM" then
        return (MultModule.MultThing(a2))
    end

    return (MultModule.MultThingChem(a2))
end

local function calculateOP(a1, a2, a3, a4, a5, a6, a7) -- Line: 80
    if a7:GetAttribute("TotalHealth") and not string.find(a7.Name, "Wheel") then
        if not a1:GetAttribute("heli") and not a1:GetAttribute("plane") then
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

local function playHitSound(a1) -- Line: 98; upvalues: Debris (val)
    local CritSound = game.ReplicatedStorage.CritSound
    local v1 = CritSound:Clone()
    v1.Playing = true
    v1.SoundGroup = game.SoundService.Unaffected
    v1.Parent = workspace.Projectiles

    Debris:AddItem(v1, CritSound.TimeLength / CritSound.PlaybackSpeed)
end

function v1.PenArmour(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21)
    -- Line: 109
    -- upvalues: MultModule (val), u37 (val), calculateOP (val), crewtbl (val), penSim (val), u39 (val)
    -- upvalues: encryptWithKey (val), Debris (val), u34 (val)
    local v1, v2
    local u713 = 1

    if a16.Name == "HE" then
        u713 = 6
    elseif a16.Name == "HESH" then
        u713 = 2
    end

    local Value = a16.Parent.Parent.DamageMult.Value
    local v3 = {}
    local Value_2 = a16.ExplosiveMult.Value
    local Unit = a4.Unit
    local Name = a16.Name
    local v4 = if Name == "HEAT" then
        MultModule.MultThingChem(a7)
    else
        if Name == "HE" then
            MultModule.MultThingChem(a7)
        else
            if Name == "HESH" then
                MultModule.MultThingChem(a7)
            else
                if Name ~= "ATGM" then
                    MultModule.MultThing(a7)
                else
                    MultModule.MultThingChem(a7)
    local Unit_2 = a4.Unit
    local v5 = math.deg((math.acos(-(a8:Dot(Unit_2)))))
    local v6 = if a7.Name ~= "Horizontal Drive" then
        if a7.Name ~= "Turret Ring" then
            Ray.new(a2 - a8 * 3 * v4, a8 * 3 * v4)
        else
            Ray.new(a2 + a8 * 1.5, -a8 * 1.5)
    else
        if a7:GetAttribute("NotRing") ~= true then
            Ray.new(a2 - a8 * 1, a8 * 1)
        else
            if a7.Name ~= "Turret Ring" then
                Ray.new(a2 - a8 * 3 * v4, a8 * 3 * v4)
            else
                Ray.new(a2 + a8 * 1.5, -a8 * 1.5)
    u37.IncludeInstances = {a7}
    local v7 = workspace:Raycast(v6.Origin, v6.Direction, u37)

    if v7 then
        local Instance_2 = v7.Instance
    end

    local Position = v7 and v7.Position or v6.Origin + v6.Direction
    local Normal = v7 and v7.Normal

    if 0.00166 < (a2 - Position).Magnitude then
        local v8 = a3 / 280.112

        if (a2 - Position).Magnitude / v4 < v8 then
            local v9

            if a13 == false and a7:GetAttribute("Owner") then
                game.ReplicatedStorage.ReplicateDmgInd:FireServer(game.Players:FindFirstChild((a7:GetAttribute("Owner"))), true, a6, a1.HullNode.Position)
            end

            v2 = math.clamp(a3 - (a2 - Position).Magnitude / 0.00357, a6 / 3, 9999)

            if a7.Transparency ~= 1 then
                game.ReplicatedStorage.ReplicatorShellMark:FireServer(a7, a7.CFrame:ToObjectSpace((CFrame.new(a2, a2 + a8))), "rbxassetid://8717994699", a6, a6 * 2 / 280.112, a16)
                game.ReplicatedStorage.ReplicatorShellMark:FireServer(a7, a7.CFrame:ToObjectSpace((CFrame.new(Position, Position + Normal))), "rbxassetid://8717994699", a6, a6 * 2 / 280.112, a16)
            end

            if not a7:GetAttribute("Owner") then
                v9 = a2
            else
                local Damage, Instance_3, Normal_2, Position_3, v10, v11, v12, v13, v14, v15
                local u769 = workspace.Vehicles["Chassis" .. a7:GetAttribute("Owner")]
                local v16 = workspace.Vehicles["Chassis" .. a7:GetAttribute("Owner")]
                local Attribute_2 = v16:GetAttribute("heli") or v16:GetAttribute("plane")
                local Value_3 = if not Attribute_2 then
                    v16.Turret[v16.TurretStr.Value].Config.TurretWeight.Value
                else
                    3
                local Value_4 = if not Attribute_2 then
                    v16.Hull[v16.HullStr.Value].Config.HullWeight.Value
                else
                    3

                for i = 1, (math.clamp((a6 / 30) ^ 3 * Value_2 + 10, 10, 1000)) do
                    local function calculateThicknessAndDamage(a1, a2, a3, a4, a5, a6, a7_2, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18)
                        -- Line: 160
                        -- upvalues: calculateOP (upval), u769 (val), Value_2 (val), Value_4 (val), Value_3 (val)
                        -- upvalues: u713 (ref), Value (val), a21 (val), a7 (val), MultModule (upval), crewtbl (upval)
                        -- upvalues: penSim (upval), u39 (upval), calculateThicknessAndDamage (val)
                        local v1

                        if not a5 then
                            return
                        end

                        if a5:GetAttribute("Owner") then
                            a16 = calculateOP(u769, a16, Value_2, a3, Value_4, Value_3, a5)

                            if a5:GetAttribute("Health") then
                                a9 = a17.Damage(a18, a2, false, (math.clamp((a3 / 24) ^ 2, 4, 10000)) * u713 * 5 * Value, a5, a3, a6, a7_2, a8, a9, u769, a21)
                            elseif a17.shouldShowNonDamagingSpall() then
                                a9 = a17.Damage(a18, a2, false, 0, a5, a3, a6, a7_2, a8, a9, u769, a21)
                            end
                        end

                        table.insert(a15, a5)

                        if not a7 then
                            v1 = 1
                        else
                            local Name = a10.Name
                            v1 = (if Name == "HEAT" then
                                MultModule.MultThingChem(a5)
                            else
                                if Name == "HE" then
                                    MultModule.MultThingChem(a5)
                                else
                                    if Name == "HESH" then
                                        MultModule.MultThingChem(a5)
                                    else
                                        if Name ~= "ATGM" then
                                            MultModule.MultThing(a5)
                                        else
                                            MultModule.MultThingChem(a5))
                                * a16
                                or 1
                        end

                        local Magnitude = (a1 - a2).Magnitude
                        local v2 = Magnitude / 3.57
                        local v3 = if not table.find(crewtbl, a5.Name) then
                            (100 * Magnitude) ^ 2 / 100
                        else
                            0
                        v2 = a12 * v1 - a13 - v3
                        local v4 = penSim(a2, a11, a5, v2, a14)

                        if v4 then
                            u39.ExcludeInstances = a15
                            local v5 = workspace:Raycast(a2 - a11 * 0.007, a11 * 20, u39)
                            local Instance_2 = v5 and v5.Instance
                            local Position = v5 and v5.Position
                                or a2 - a11 * 0.007 + a11 * 20

                            if v5 then
                                local Normal = v5.Normal
                            end

                            calculateThicknessAndDamage(a2, Position, a3, a4, Instance_2, a6, a7_2, a8, a9, a10, a11, a12, a13 + v4 / v1, a14, a15, a16, a17, a18)
                        end
                    end

                    v16 = {workspace.Projectiles, workspace.Vehicles, a7}
                    v12 = math.rad((math.random(-180, 180)))
                    v13 = math.rad((math.random(-180, 180)))
                    v14 = (CFrame.new(Vector3.new(0, 0, 0), -a8))
                        * CFrame.Angles(0, 0, v13)
                        * CFrame.Angles(0, v12, 0).LookVector
                    u39.ExcludeInstances = v16
                    v13 = workspace:Raycast(Position - v14 * 0.007, v14 * 30, u39)
                    Instance_3 = v13 and v13.Instance
                    Position_3 = v13 and v13.Position or Position - v14 * 0.007 + v14 * 30

                    if v13 then
                        Normal_2 = v13.Normal
                    end

                    table.insert(v16, Instance_3)

                    Damage = require(game.ReplicatedStorage.VehicleModuleScripts.Damage)

                    if Instance_3 then
                        v2 = v2 - (v9 - Position).Magnitude / 0.00357 / v4
                        calculateThicknessAndDamage(v9, Position_3, v15, v1, Instance_3, v17, v18, v10, v3, v11, v14, v2, 0, v19, v16, 1, Damage, v9)
                    end
                end

                local v20 = 0

                if v3 then
                    for k, v in next, v3 do
                        v20 = v20 + 1
                    end
                end

                if v20 > 0 then
                    local Attribute_3 = v10 and v10[1] and v10[1]:GetAttribute("Owner")
                    local v21 = Attribute_3
                        and workspace.Vehicles:FindFirstChild("Chassis" .. Attribute_3)

                    if v21 then
                        local v22, v23, v24
                        local v25 = math.random()
                        v12 = (if not v21.HullNode:GetAttribute("Server") then
                            game.Players[Attribute_3].UserId
                        else
                            1)
                            * 5769
                            * v25
                            * (#v21.HullStr.Value + #v21.TurretStr.Value
                                + #v21.GunStr.Value)
                            + math.floor(v9.Magnitude + 0.5) % 321
                        v13 = encryptWithKey(v3, 77020)
                        local CritSound = game.ReplicatedStorage.CritSound
                        local v26 = CritSound:Clone()
                        v26.Playing = true
                        v26.SoundGroup = game.SoundService.Unaffected
                        v26.Parent = workspace.Projectiles

                        Debris:AddItem(v26, CritSound.TimeLength / CritSound.PlaybackSpeed)
                        game.ReplicatedStorage.ReplicatorShellHit:FireServer(v12, v25, v23, v13, nil, nil, v10, v11, v9, nil, v22, v15, nil, Unit, u34 and u34.packet(v24, v10[1], v9, Unit))
                    end
                end
            end

            return false, v9, Unit_2, true
        end
    end

    if a13 == false and a7:GetAttribute("Owner") then
        game.ReplicatedStorage.ReplicateDmgInd:FireServer(game.Players:FindFirstChild((a7:GetAttribute("Owner"))), false, a6, a1.HullNode.Position)
    end

    if a7.Transparency == 1 then
        return false, false, false
    end

    game.ReplicatedStorage.ReplicatorShellMark:FireServer(a7, a7.CFrame:ToObjectSpace((CFrame.new(a2, a2 + a8))), "rbxassetid://64658551", a6, a6 * 8 / 280.112, a16)

    local Value_5 = a16.RicochetAngle.Value

    if not (Value_5 * (shared.qtune and shared.qtune.ricochet or 1) < v5) then
        return false, false, false
    end

    v1 = a17 / 3
    v2 = a3 / 3

    return false, a2, Unit - 5 * Unit:Dot(a8) * a8, true
end

return v1