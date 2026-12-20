-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Extra
-- Decompile time: 179.90 ms

return {
    init = function(a1) -- Line: 3
        task.delay(
            2,
            function() -- Line: 4; upvalues: a1 (val)
                local Children, Children_2, Children_3, Children_4, Descendants, Descendants_2, Descendants_3,
                    Descendants_4, Descendants_5, Descendants_6, Pivot, PrimaryPart, RunService, Sounds, X, Y, _next,
                    _next_10, _next_11, _next_2, _next_3, _next_4, _next_5, _next_6, _next_7, _next_8, _next_9,
                    _shared, _shared_4, ammoTextLbl, ammoracktbl, calcRatio, checkModules, crewAttr, destroyTrackGui,
                    fitBoxes, fitReach, modulesAttr, new_3, resourcetext, secondaryMslTbl, setTxtColMod,
                    startViewport, stopViewport, trackView, u2494, u2500, u2506, u2516, u2520, u2525, u2543, u416,
                    u417, u438, u439, u440, updateAmmoBBGui, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
                    v14, v15, v16, v17, v18, v19, v20, v21, xAngle, yAngle, zAngle
                local dispatch = 0

                while true do
                    if dispatch < 218 then
                        if dispatch < 109 then
                            if dispatch < 88 then
                                if dispatch < 31 then
                                    u2494 = a1.hullModel2:Clone()
                                    u2500 = a1.turretModel2:Clone()
                                    u2506 = a1.gunModel2:Clone()
                                    Sounds = game:GetService("SoundService").Sounds
                                    u2516 = {}
                                    u2520 = {}
                                    u2525 = {}
                                    X = 0
                                    RunService = game:GetService("RunService")
                                    Y = a1.hullModelConfig.HzPos.Value.Y
                                    u2543 = {}

                                    function calcRatio(a1, a2) -- Line: 23
                                        if not a2 then
                                            return
                                        end

                                        local v1 = a1:GetAttribute("Health")
                                        local Attribute = a1:GetAttribute("TotalHealth")

                                        if v1 / Attribute < a2 then
                                            a2 = v1 / Attribute
                                        end

                                        return a2
                                    end

                                    function setTxtColMod(a1, a2) -- Line: 34
                                        if a1 == 1 then
                                            a2.TextColor3 = Color3.fromRGB(200, 200, 200)
                                            return
                                        end

                                        if a1 <= 0 then
                                            a2.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                            return
                                        end

                                        a2.TextColor3 = Color3.fromHSV(a1 / 3, 1, 1)
                                    end

                                    function destroyTrackGui() -- Line: 44; upvalues: a1 (upval)
                                        local _next = next
                                        local Children, Children_2 = workspace.Vehicles:GetChildren()

                                        for k, v in _next, Children, Children_2 do
                                            if v:FindFirstChild("HullNode")
                                                and v.HullNode:FindFirstChild("TrAttach") then
                                                v.HullNode.TrAttach:Destroy()
                                            end
                                        end

                                        local _next_2 = next
                                        local Children_3, Children_4 = a1.player.PlayerGui.ViewPort:GetChildren()

                                        for k2, i in _next_2, Children_3, Children_4 do
                                            if i.Name == "LineFrame" then
                                                i:Destroy()
                                            end
                                        end
                                    end

                                    function checkModules(a1_2, a2, a3)
                                        -- Line: 57
                                        -- upvalues: a1 (upval), Sounds (val), destroyTrackGui (val)
                                        if a2.Name == "Engine" then
                                            if (a2:GetAttribute("Health")) == a2:GetAttribute("TotalHealth") then
                                                shared.engineMult = 1
                                            else
                                                local _shared = shared
                                                _shared.engineMult = ((math.clamp(a2:GetAttribute("Health"), 0, (1 / 0)))
                                                    / a2:GetAttribute("TotalHealth"))
                                                    ^ 0.7
                                            end

                                            if (a2:GetAttribute("Health")) <= 0 then
                                                task.defer(function() -- Line: 67; upvalues: a1 (upval), a2 (val)
                                                    shared.stopRep()
                                                    a1.fireTw(a2)
                                                end)
                                            end
                                        elseif a2.Name ~= "Transmission" then
                                            if a2.Name ~= "Radio" then
                                                if a2.Name ~= "Horizontal Drive" then
                                                    if a2.Name ~= "Vertical Drive" then
                                                        if a2.Name ~= "Breech" then
                                                            if a2.Name == "Cannon" then
                                                                if (a2:GetAttribute("Health"))
                                                                    == a2:GetAttribute("TotalHealth") then
                                                                    shared.multCannon = 1
                                                                else
                                                                    local _shared_7 = shared
                                                                    _shared_7.multCannon = ((math.clamp(a2:GetAttribute("Health"), 0, (1 / 0)))
                                                                        / a2:GetAttribute("TotalHealth"))
                                                                        ^ 0.7
                                                                end

                                                                if not ((a2:GetAttribute("Health")) <= 0) then
                                                                    shared.canCannonFire = true
                                                                else
                                                                    shared.canCannonFire = false
                                                                end
                                                            elseif not string.find(a2.Name, "Fuel Tank") then
                                                                if a2:GetAttribute("Blowout") == true
                                                                    and (a2:GetAttribute("Health")) <= 0
                                                                    and not a2:GetAttribute("CaughtFire") then
                                                                    task.defer(function()
                                                                        -- Line: 136
                                                                        -- upvalues: a2 (val), a1 (upval)
                                                                        shared.stopRep()
                                                                        a2:SetAttribute("CaughtFire", true)
                                                                        a1.fireTw(a2)
                                                                    end)
                                                                end
                                                            elseif (a2:GetAttribute("Health")) <= 0
                                                                and not a2:GetAttribute("CaughtFire") then
                                                                task.defer(function()
                                                                    -- Line: 128
                                                                    -- upvalues: a2 (val), a1 (upval)
                                                                    shared.stopRep()
                                                                    a2:SetAttribute("CaughtFire", true)
                                                                    a1.fireTw(a2)
                                                                end)
                                                            end
                                                        elseif (a2:GetAttribute("Health"))
                                                            == a2:GetAttribute("TotalHealth") then
                                                            shared.breechMult = 1
                                                        else
                                                            local _shared_6 = shared
                                                            _shared_6.breechMult = ((math.clamp(a2:GetAttribute("Health"), 0, (1 / 0)))
                                                                / a2:GetAttribute("TotalHealth"))
                                                                ^ 0.25
                                                        end
                                                    elseif (a2:GetAttribute("Health"))
                                                        == a2:GetAttribute("TotalHealth") then
                                                        shared.vtMult = 1
                                                    else
                                                        local _shared_5 = shared
                                                        _shared_5.vtMult = ((math.clamp(a2:GetAttribute("Health"), 0, (1 / 0)))
                                                            / a2:GetAttribute("TotalHealth"))
                                                            ^ 0.7
                                                    end
                                                elseif (a2:GetAttribute("Health")) == a2:GetAttribute("TotalHealth") then
                                                    if not ((a2:GetAttribute("Health")) <= 0) then
                                                        shared.hzMult = 1
                                                    else
                                                        shared.hzMult = 0
                                                    end
                                                elseif 0 < (a2:GetAttribute("Health")) then
                                                    local _shared_4 = shared
                                                    _shared_4.hzMult = ((math.clamp(a2:GetAttribute("Health"), 0, (1 / 0)))
                                                        / a2:GetAttribute("TotalHealth"))
                                                        ^ 0.7
                                                elseif not ((a2:GetAttribute("Health")) <= 0) then
                                                    shared.hzMult = 1
                                                else
                                                    shared.hzMult = 0
                                                end
                                            elseif (a2:GetAttribute("Health")) == a2:GetAttribute("TotalHealth") then
                                                shared.radioMult = 1
                                            else
                                                local _shared_3 = shared
                                                _shared_3.radioMult = ((math.clamp(a2:GetAttribute("Health"), 0, (1 / 0)))
                                                    / a2:GetAttribute("TotalHealth"))
                                                    ^ 0.7
                                            end
                                        elseif (a2:GetAttribute("Health")) == a2:GetAttribute("TotalHealth") then
                                            shared.transMult = 1
                                        else
                                            local _shared_2 = shared
                                            _shared_2.transMult = ((math.clamp(a2:GetAttribute("Health"), 0, (1 / 0)))
                                                / a2:GetAttribute("TotalHealth"))
                                                ^ 0.7
                                        end

                                        if a2.Name == "Ammunition"
                                            and (a2:GetAttribute("Health")) <= 0
                                            and a2:GetAttribute("Blowout") ~= true
                                            and a1.chassis:GetAttribute("Dead") ~= true then
                                            if shared.fkeyhb then
                                                shared.fkeyhb:Disconnect()
                                            end

                                            if shared.fkeyhb2 then
                                                shared.fkeyhb2:Disconnect()
                                            end

                                            if shared.jkeyhb then
                                                shared.jkeyhb:Disconnect()
                                            end

                                            if Sounds:FindFirstChild("eqgroup") then
                                                Sounds.eqgroup:Destroy()
                                            end

                                            if a1.notifGuiOwn:FindFirstChild("RepairLabel") then
                                                a1.notifGuiOwn.RepairLabel:Destroy()
                                            end

                                            if a1.notifGuiOwn:FindFirstChild("UnRepairLabel") then
                                                a1.notifGuiOwn.UnRepairLabel:Destroy()
                                            end

                                            if a1.player.PlayerGui.RepairGUIs:FindFirstChild("Frame") then
                                                a1.player.PlayerGui.RepairGUIs.Frame:Destroy()
                                            end

                                            shared.AmmoKO = true
                                            destroyTrackGui()
                                        end
                                    end

                                    _next = next
                                    Descendants, Descendants_2 = u2494:GetDescendants()
                                    local dispatchExit = nil

                                    for k4, k5 in _next, Descendants, Descendants_2 do
                                        local dispatch2 = 1

                                        while true do
                                            if dispatch2 < 15 then
                                                if dispatch2 < 8 then
                                                    if dispatch2 < 4 then
                                                        dispatch2 = if dispatch2 < 2 then
                                                            if k5:IsA("BasePart") then 4 else 2
                                                        else
                                                            if dispatch2 < 3 then
                                                                if k5:IsA("Model") then 4 else 3
                                                            else
                                                                if not k5:IsA("Folder") then 7 else 4
                                                    elseif dispatch2 < 6 then
                                                        dispatch2 = if dispatch2 < 5 then
                                                            if k5.Name == "Wheel" then 7 else 5
                                                        else
                                                            if not k5:IsA("MeshPart") then 8 else 6
                                                    else
                                                        if not (dispatch2 < 7) then
                                                            k5:Destroy()
                                                            break
                                                        end

                                                        dispatch2 = if k5.CollisionGroup ~= "1IGNORED" then
                                                            8
                                                        else
                                                            7
                                                    end
                                                elseif dispatch2 < 11 then
                                                    if dispatch2 < 9 then
                                                        if not k5:IsA("BasePart") then
                                                            break
                                                        else
                                                            dispatch2 = 9
                                                        end
                                                    elseif dispatch2 < 10 then
                                                        if k5.Name == "HullNode" then
                                                            break
                                                        else
                                                            dispatch2 = 10
                                                        end
                                                    elseif k5.Name == "TopPoint" then
                                                        break
                                                    else
                                                        dispatch2 = 11
                                                    end
                                                elseif dispatch2 < 13 then
                                                    if dispatch2 < 12 then
                                                        if k5.Name == "Ref" then
                                                            break
                                                        else
                                                            dispatch2 = 12
                                                        end
                                                    elseif k5.Name == "GunnerSight" then
                                                        break
                                                    else
                                                        dispatch2 = 13
                                                    end
                                                elseif dispatch2 < 14 then
                                                    k5.Anchored = true
                                                    dispatch2 = if not table.find(a1.moduleTable, k5.Name) then
                                                        20
                                                    else
                                                        14
                                                else
                                                    dispatch2 = if not k5:GetAttribute("Health") then 20 else 15
                                                end
                                            elseif dispatch2 < 22 then
                                                if dispatch2 < 18 then
                                                    if dispatch2 < 16 then
                                                        k5.Material = Enum.Material.Metal
                                                        table.insert(u2516, k5)

                                                        dispatch2 = if not k5:IsA("Part") then 18 else 16
                                                    elseif dispatch2 < 17 then
                                                        dispatch2 = if k5:GetAttribute("Health") then 18 else 17
                                                    else
                                                        k5.Transparency = 1
                                                        dispatch2 = 19
                                                    end
                                                elseif dispatch2 < 20 then
                                                    if not (dispatch2 < 19) then
                                                        k5.CollisionGroup = "1IGNORED"
                                                        break
                                                    end

                                                    k5.Transparency = 0
                                                    dispatch2 = 19
                                                else
                                                    if not (dispatch2 < 21) then
                                                        k5.Material = Enum.Material.Metal
                                                        k5.Transparency = 0

                                                        table.insert(u2520, k5)

                                                        k5.CollisionGroup = "1IGNORED"
                                                        break
                                                    end

                                                    dispatch2 = if not table.find(a1.crewTable, k5.Name) then
                                                        22
                                                    else
                                                        21
                                                end
                                            elseif dispatch2 < 26 then
                                                if dispatch2 < 24 then
                                                    if not (dispatch2 < 23) then
                                                        k5.Material = Enum.Material.ForceField
                                                        k5.CollisionGroup = "1IGNORED"
                                                        break
                                                    end

                                                    dispatch2 = if not shared.DetailedHitcam.Value then
                                                        24
                                                    else
                                                        23
                                                elseif dispatch2 < 25 then
                                                    if k5:IsA("Model") then
                                                        break
                                                    else
                                                        dispatch2 = 25
                                                    end
                                                elseif k5.Name == "HullNode" then
                                                    break
                                                else
                                                    dispatch2 = 26
                                                end
                                            elseif not (dispatch2 < 28) then
                                                if not (dispatch2 < 29) then
                                                    k5:Destroy()
                                                    break
                                                end

                                                if k5.Name == "GunMount" then
                                                    break
                                                else
                                                    dispatch2 = 29
                                                end
                                            elseif dispatch2 < 27 then
                                                if k5.Name == "FollowHz" then
                                                    break
                                                else
                                                    dispatch2 = 27
                                                end
                                            elseif k5.Name == "FollowVt" then
                                                break
                                            else
                                                dispatch2 = 28
                                            end
                                        end

                                        if dispatchExit then
                                            break
                                        end
                                    end

                                    dispatch = 31
                                elseif dispatch < 62 then
                                    _next_2 = next
                                    Descendants_3, Descendants_4 = u2500:GetDescendants()
                                    local dispatchExit2 = nil

                                    for k6, n in _next_2, Descendants_3, Descendants_4 do
                                        local dispatch3 = 32

                                        while true do
                                            if dispatch3 < 46 then
                                                if dispatch3 < 39 then
                                                    if dispatch3 < 35 then
                                                        dispatch3 = if dispatch3 < 33 then
                                                            if n:IsA("BasePart") then 35 else 33
                                                        else
                                                            if dispatch3 < 34 then
                                                                if n:IsA("Model") then 35 else 34
                                                            else
                                                                if not n:IsA("Folder") then 37 else 35
                                                    elseif dispatch3 < 37 then
                                                        dispatch3 = if dispatch3 < 36 then
                                                            if not n:IsA("MeshPart") then 38 else 36
                                                        else
                                                            if n.CollisionGroup ~= "1IGNORED" then 38 else 37
                                                    elseif dispatch3 < 38 then
                                                        n:Destroy()
                                                        break
                                                    elseif not n:IsA("BasePart") then
                                                        break
                                                    else
                                                        dispatch3 = 39
                                                    end
                                                elseif dispatch3 < 42 then
                                                    if dispatch3 < 40 then
                                                        if n.Name == "FollowHz" then
                                                            break
                                                        else
                                                            dispatch3 = 40
                                                        end
                                                    elseif dispatch3 < 41 then
                                                        if n.Name == "FollowVt" then
                                                            break
                                                        else
                                                            dispatch3 = 41
                                                        end
                                                    elseif n.Name == "TopPoint" then
                                                        break
                                                    else
                                                        dispatch3 = 42
                                                    end
                                                elseif dispatch3 < 44 then
                                                    if dispatch3 < 43 then
                                                        if n.Name == "Ref" then
                                                            break
                                                        else
                                                            dispatch3 = 43
                                                        end
                                                    elseif n.Name == "GunnerSight" then
                                                        break
                                                    else
                                                        dispatch3 = 44
                                                    end
                                                elseif dispatch3 < 45 then
                                                    n.Anchored = true
                                                    dispatch3 = if not table.find(a1.moduleTable, n.Name) then
                                                        51
                                                    else
                                                        45
                                                else
                                                    dispatch3 = if not n:GetAttribute("Health") then 51 else 46
                                                end
                                            elseif dispatch3 < 53 then
                                                if dispatch3 < 49 then
                                                    if dispatch3 < 47 then
                                                        n.Material = Enum.Material.Metal
                                                        table.insert(u2516, n)

                                                        dispatch3 = if not n:IsA("Part") then 49 else 47
                                                    elseif dispatch3 < 48 then
                                                        dispatch3 = if n:GetAttribute("Health") then 49 else 48
                                                    else
                                                        n.Transparency = 1
                                                        dispatch3 = 50
                                                    end
                                                elseif dispatch3 < 51 then
                                                    if not (dispatch3 < 50) then
                                                        n.CollisionGroup = "1IGNORED"
                                                        break
                                                    end

                                                    n.Transparency = 0
                                                    dispatch3 = 50
                                                else
                                                    if not (dispatch3 < 52) then
                                                        n.Material = Enum.Material.Metal
                                                        n.Transparency = 0

                                                        table.insert(u2520, n)

                                                        n.CollisionGroup = "1IGNORED"
                                                        break
                                                    end

                                                    dispatch3 = if not table.find(a1.crewTable, n.Name) then
                                                        53
                                                    else
                                                        52
                                                end
                                            elseif dispatch3 < 57 then
                                                if dispatch3 < 55 then
                                                    if not (dispatch3 < 54) then
                                                        n.Material = Enum.Material.ForceField
                                                        n.CollisionGroup = "1IGNORED"
                                                        break
                                                    end

                                                    dispatch3 = if not shared.DetailedHitcam.Value then
                                                        55
                                                    else
                                                        54
                                                elseif dispatch3 < 56 then
                                                    if n:IsA("Model") then
                                                        break
                                                    else
                                                        dispatch3 = 56
                                                    end
                                                elseif n.Name == "HullNode" then
                                                    break
                                                else
                                                    dispatch3 = 57
                                                end
                                            elseif not (dispatch3 < 59) then
                                                if not (dispatch3 < 60) then
                                                    n:Destroy()
                                                    break
                                                end

                                                if n.Name == "GunMount" then
                                                    break
                                                else
                                                    dispatch3 = 60
                                                end
                                            elseif dispatch3 < 58 then
                                                if n.Name == "FollowHz" then
                                                    break
                                                else
                                                    dispatch3 = 58
                                                end
                                            elseif n.Name == "FollowVt" then
                                                break
                                            else
                                                dispatch3 = 59
                                            end
                                        end

                                        if dispatchExit2 then
                                            break
                                        end
                                    end

                                    dispatch = 62
                                else
                                    _next_3 = next
                                    Descendants_5, Descendants_6 = u2506:GetDescendants()
                                    local dispatchExit3 = nil

                                    for k7, m in _next_3, Descendants_5, Descendants_6 do
                                        local dispatch4 = 63

                                        while true do
                                            if dispatch4 < 75 then
                                                if dispatch4 < 69 then
                                                    if dispatch4 < 66 then
                                                        dispatch4 = if dispatch4 < 64 then
                                                            if m:IsA("BasePart") then 66 else 64
                                                        else
                                                            if dispatch4 < 65 then
                                                                if m:IsA("Model") then 66 else 65
                                                            else
                                                                if not m:IsA("Folder") then 68 else 66
                                                    elseif dispatch4 < 67 then
                                                        dispatch4 = if not m:IsA("MeshPart") then 69 else 67
                                                    else
                                                        if not (dispatch4 < 68) then
                                                            m:Destroy()
                                                            break
                                                        end

                                                        dispatch4 = if m.CollisionGroup ~= "1IGNORED" then
                                                            69
                                                        else
                                                            68
                                                    end
                                                elseif dispatch4 < 72 then
                                                    dispatch4 = if dispatch4 < 70 then
                                                        if m.Name == "GunMount" then 72 else 70
                                                    else
                                                        if dispatch4 < 71 then
                                                            if m.Name == "GunBrick" then 72 else 71
                                                        else
                                                            if m.Name ~= "RecoilMount" then 73 else 72
                                                elseif dispatch4 < 73 then
                                                    m.Anchored = true
                                                    break
                                                elseif dispatch4 < 74 then
                                                    if not m:IsA("BasePart") then
                                                        break
                                                    else
                                                        dispatch4 = 74
                                                    end
                                                elseif m.Name == "GunMount" then
                                                    break
                                                else
                                                    dispatch4 = 75
                                                end
                                            elseif dispatch4 < 81 then
                                                if dispatch4 < 78 then
                                                    if dispatch4 < 76 then
                                                        if m.Name == "GunBrick" then
                                                            break
                                                        else
                                                            dispatch4 = 76
                                                        end
                                                    elseif dispatch4 < 77 then
                                                        m.Anchored = true
                                                        dispatch4 = if not table.find(a1.moduleTable, m.Name) then
                                                            79
                                                        else
                                                            77
                                                    else
                                                        dispatch4 = if not m:GetAttribute("Health") then
                                                            79
                                                        else
                                                            78
                                                    end
                                                elseif dispatch4 < 79 then
                                                    m.Transparency = 0
                                                    m.Material = Enum.Material.Metal

                                                    table.insert(u2516, m)

                                                    m.CollisionGroup = "1IGNORED"
                                                    break
                                                else
                                                    if not (dispatch4 < 80) then
                                                        m.Material = Enum.Material.ForceField
                                                        m.CollisionGroup = "1IGNORED"
                                                        break
                                                    end

                                                    dispatch4 = if not shared.DetailedHitcam.Value then
                                                        81
                                                    else
                                                        80
                                                end
                                            elseif dispatch4 < 84 then
                                                if dispatch4 < 82 then
                                                    if m:IsA("Model") then
                                                        break
                                                    else
                                                        dispatch4 = 82
                                                    end
                                                elseif dispatch4 < 83 then
                                                    if m.Name == "HullNode" then
                                                        break
                                                    else
                                                        dispatch4 = 83
                                                    end
                                                elseif m.Name == "FollowHz" then
                                                    break
                                                else
                                                    dispatch4 = 84
                                                end
                                            elseif not (dispatch4 < 85) then
                                                if not (dispatch4 < 86) then
                                                    m:Destroy()
                                                    break
                                                end

                                                if m.Name == "GunMount" then
                                                    break
                                                else
                                                    dispatch4 = 86
                                                end
                                            elseif m.Name == "FollowVt" then
                                                break
                                            else
                                                dispatch4 = 85
                                            end
                                        end

                                        if dispatchExit3 then
                                            break
                                        end
                                    end

                                    dispatch = 88
                                end
                            elseif dispatch < 97 then
                                if dispatch < 96 then
                                    _next_4 = next
                                    trackView = a1.trackView
                                    v3 = nil
                                    local dispatchExit4 = nil

                                    for k8, i5 in _next_4, trackView, v3 do
                                        local dispatch5 = 89

                                        while true do
                                            if not (dispatch5 < 91) then
                                                if not (dispatch5 < 94) then
                                                    table.insert(u2516, i5)

                                                    i5.CollisionGroup = "1IGNORED"
                                                    break
                                                end

                                                _next_11 = next
                                                Children_3, Children_4 = i5:GetChildren()
                                                local dispatchExit5 = nil

                                                for k9, i6 in _next_11, Children_3, Children_4 do
                                                    local dispatch6 = 92

                                                    while true do
                                                        i6:Destroy()
                                                        break
                                                    end

                                                    if dispatchExit5 then
                                                        break
                                                    end
                                                end

                                                dispatch5 = 94
                                            elseif dispatch5 < 90 then
                                                dispatch5 = if string.find(i5.Name, "Track") then
                                                    91
                                                else
                                                    90
                                            elseif not string.find(i5.Name, "Wheel") then
                                                break
                                            else
                                                dispatch5 = 91
                                            end
                                        end

                                        if dispatchExit4 then
                                            break
                                        end
                                    end

                                    dispatch = 96
                                else
                                    table.sort(
                                        u2516,
                                        function(a1, a2) -- Line: 313
                                            return (a1:GetAttribute("PartRef")) < a2:GetAttribute("PartRef")
                                        end
                                    )

                                    table.sort(
                                        a1.modulesAttr,
                                        function(a1, a2) -- Line: 317
                                            return (a1.Name:lower()) < a2.Name:lower()
                                        end
                                    )

                                    table.sort(
                                        a1.crewAttr,
                                        function(a1, a2) -- Line: 321
                                            return (a1.Name:lower()) < a2.Name:lower()
                                        end
                                    )

                                    table.sort(
                                        u2516,
                                        function(a1, a2) -- Line: 325
                                            return (a1.Name:lower()) < a2.Name:lower()
                                        end
                                    )

                                    table.sort(
                                        u2520,
                                        function(a1, a2) -- Line: 329
                                            return (a1.Name:lower()) < a2.Name:lower()
                                        end
                                    )

                                    v1 = false
                                    v2 = false
                                    v3 = false
                                    v4 = false
                                    v5 = false
                                    v6 = false
                                    v7 = false
                                    v8 = false
                                    v9 = false
                                    v10 = false
                                    shared.aoeitems = {}
                                    dispatch = if shared.chassisConns then 98 else 97
                                end
                            elseif dispatch < 98 then
                                shared.chassisConns = {}
                                dispatch = 98
                            else
                                function resourcetext(a1) -- Line: 351
                                    local v1 = math.floor(((a1:GetAttribute("resources")) or 0) * 10 + 0.5)
                                        / 10
                                    return not (v1 % 1 ~= 0) and string.format("%d", v1)
                                        or tostring(v1)
                                end

                                local dispatchExit6 = nil

                                for k10, i7 in pairs(a1.chassis:GetDescendants()) do
                                    local u1740
                                    local dispatch7 = 99

                                    while true do
                                        if dispatch7 < 103 then
                                            if dispatch7 < 101 then
                                                if dispatch7 < 100 then
                                                    if not i7:GetAttribute("aoe") then
                                                        break
                                                    else
                                                        dispatch7 = 100
                                                    end
                                                elseif i7:FindFirstChild("yok", true) then
                                                    break
                                                else
                                                    dispatch7 = 101
                                                end
                                            elseif dispatch7 < 102 then
                                                new_3 = Instance.new
                                                v13 = "Attachment"
                                                dispatch7 = if not i7:IsA("Model") then 103 else 102
                                            else
                                                PrimaryPart = i7.PrimaryPart
                                                dispatch7 = if PrimaryPart then 104 else 103
                                            end
                                        elseif dispatch7 < 105 then
                                            if dispatch7 < 104 then
                                                PrimaryPart = i7
                                                dispatch7 = 104
                                            else
                                                v12 = new_3(v13, PrimaryPart)
                                                v12.Name = "yok"
                                                v12.Position = Vector3.new(0, 0, 0)
                                                v13 = Instance.new("BillboardGui", v12)
                                                v13.Enabled = false
                                                v13.Size = UDim2.new(2, 0, 0.4, 0)
                                                v13.Adornee = v12
                                                u1740 = Instance.new("TextLabel", v13)
                                                u1740.TextStrokeTransparency = 0.8
                                                u1740.BackgroundTransparency = 0.5
                                                u1740.RichText = true
                                                v15 = "<font color=\"rgb(147,149,151)\">"
                                                v16 = "Resources"
                                                v17 = "</font>"
                                                v18 = ": "
                                                v19 = "<font color=\"rgb(245,223,77)\">"
                                                v21 = math.floor(((i7:GetAttribute("resources")) or 0) * 10 + 0.5)
                                                    / 10
                                                dispatch7 = if v21 % 1 ~= 0 then 106 else 105
                                            end
                                        elseif dispatch7 < 106 then
                                            v20 = string.format("%d", v21)
                                            dispatch7 = if v20 then 107 else 106
                                        else
                                            if not (dispatch7 < 107) then
                                                u1740.Text = v15
                                                    .. v16 .. v17 .. v18 .. v19 .. v20 .. "</font>"
                                                u1740.Size = UDim2.new(1, 0, 1, 0)
                                                u1740.AnchorPoint = Vector2.new(0.5, 0.5)
                                                u1740.Position = UDim2.new(0.5, 0, 0.5, 0)
                                                u1740.BackgroundColor3 = Color3.new(0, 0, 0)
                                                u1740.Font = Enum.Font.Gotham
                                                u1740.TextScaled = true
                                                u1740.TextColor3 = Color3.new(1, 1, 1)
                                                v13.AlwaysOnTop = true
                                                v14 = Instance.new("UICorner", u1740)
                                                v14.CornerRadius = UDim.new(0.2, 0)
                                                v14 = (i7:GetAttributeChangedSignal("resources")):Connect(
                                                    ((function(u1740) -- upvalues: i7 (val)
                                                        return function()
                                                            -- Line: 393
                                                            -- upvalues: u1740 (val), i7 (val)
                                                            if u1740 then
                                                                local v1 = math.floor(((i7:GetAttribute("resources")) or 0) * 10 + 0.5)
                                                                    / 10
                                                                u1740.Text = "<font color=\"rgb(147,149,151)\">"
                                                                    .. "Resources"
                                                                        .. "</font>"
                                                                            .. ": "
                                                                                .. "<font color=\"rgb(245,223,77)\">"
                                                                                    .. (not (v1 % 1 ~= 0)
                                                                                        and string.format("%d", v1)
                                                                                        or tostring(v1))
                                                                                        .. "</font>"
                                                            end

                                                            if i7:GetAttribute("resources") == 0 then
                                                                for k, v in pairs(i7:GetChildren()) do
                                                                    if v:IsA("BasePart") then
                                                                        v.Transparency = 1
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end)(u1740))
                                                )

                                                table.insert(shared.chassisConns, v14)

                                                table.insert(
                                                    shared.aoeitems,
                                                    {i7, v13, u1740}
                                                )
                                                break
                                            end

                                            v20 = tostring(v21)
                                            dispatch7 = 107
                                        end
                                    end

                                    if dispatchExit6 then
                                        break
                                    end
                                end

                                dispatch = 109
                            end
                        elseif dispatch < 214 then
                            if dispatch < 207 then
                                if dispatch < 204 then
                                    _next_5 = next
                                    modulesAttr = a1.modulesAttr
                                    v11 = nil
                                    local dispatchExit7 = nil

                                    for k11, i8 in _next_5, modulesAttr, v11 do
                                        local u830
                                        local dispatch8 = 110

                                        while true do
                                            if dispatch8 < 166 then
                                                if dispatch8 < 149 then
                                                    if not (dispatch8 < 140) then
                                                        dispatch8 = if dispatch8 < 144 then
                                                            if dispatch8 < 142 then
                                                                if dispatch8 < 141 then
                                                                    if i8.Name ~= "Fuel Tank" then
                                                                        142
                                                                    else
                                                                        141
                                                                else
                                                                    if v2 then 168 else 142
                                                            else
                                                                if dispatch8 < 143 then
                                                                    if i8.Name ~= "Radiator" then 144 else 143
                                                                else
                                                                    if v3 then 168 else 144
                                                        else
                                                            if dispatch8 < 146 then
                                                                if dispatch8 < 145 then
                                                                    if i8.Name ~= "Missile" then 146 else 145
                                                                else
                                                                    if v4 then 168 else 146
                                                            else
                                                                if dispatch8 < 147 then
                                                                    if i8.Name ~= "Secondary" then
                                                                        148
                                                                    else
                                                                        147
                                                                else
                                                                    if dispatch8 < 148 then
                                                                        if v5 then 168 else 148
                                                                    else
                                                                        if i8.Name ~= "APS Radar" then
                                                                            150
                                                                        else
                                                                            149
                                                    elseif not (dispatch8 < 136) then
                                                        dispatch8 = if dispatch8 < 138 then
                                                            if dispatch8 < 137 then
                                                                if i8.Name ~= "Sensor" then 138 else 137
                                                            else
                                                                if v10 then 168 else 138
                                                        else
                                                            if dispatch8 < 139 then
                                                                if i8.Name ~= "Ammunition" then 140 else 139
                                                            else
                                                                if v1 then 168 else 140
                                                    elseif dispatch8 < 112 then
                                                        if dispatch8 < 111 then
                                                            u830 = nil
                                                            dispatch8 = if i8.Name == "Right Track" then
                                                                168
                                                            else
                                                                111
                                                        else
                                                            dispatch8 = if i8.Name == "Left Track" then
                                                                168
                                                            else
                                                                112
                                                        end
                                                    elseif dispatch8 < 113 then
                                                        dispatch8 = if string.find(i8.Name, "Wheel") then
                                                            168
                                                        else
                                                            113
                                                    else
                                                        _next_9 = next
                                                        Children, Children_2 = a1.moduleframe:GetChildren()
                                                        local dispatchExit8 = nil

                                                        for k12, i9 in _next_9, Children, Children_2 do
                                                            local dispatch9 = 114

                                                            while true do
                                                                if dispatch9 < 124 then
                                                                    if dispatch9 < 119 then
                                                                        if dispatch9 < 116 then
                                                                            if not (dispatch9 < 115) then
                                                                                dispatch9 = if i9.Text
                                                                                    ~= "Ammunition" then
                                                                                    117
                                                                                else
                                                                                    116
                                                                            elseif not i9:IsA("TextLabel") then
                                                                                break
                                                                            else
                                                                                dispatch9 = 115
                                                                            end
                                                                        elseif dispatch9 < 117 then
                                                                            v1 = true
                                                                            break
                                                                        else
                                                                            if not (dispatch9 < 118) then
                                                                                v2 = true
                                                                                break
                                                                            end

                                                                            dispatch9 = if i9.Text
                                                                                ~= "Fuel Tank" then
                                                                                119
                                                                            else
                                                                                118
                                                                        end
                                                                    elseif dispatch9 < 121 then
                                                                        if not (dispatch9 < 120) then
                                                                            v3 = true
                                                                            break
                                                                        end

                                                                        dispatch9 = if i9.Text
                                                                            ~= "Radiator" then
                                                                            121
                                                                        else
                                                                            120
                                                                    elseif dispatch9 < 122 then
                                                                        dispatch9 = if i9.Text
                                                                            ~= "Missile" then
                                                                            123
                                                                        else
                                                                            122
                                                                    elseif dispatch9 < 123 then
                                                                        v4 = true
                                                                        break
                                                                    else
                                                                        dispatch9 = if i9.Text
                                                                            ~= "Secondary" then
                                                                            125
                                                                        else
                                                                            124
                                                                    end
                                                                elseif dispatch9 < 129 then
                                                                    if dispatch9 < 126 then
                                                                        if dispatch9 < 125 then
                                                                            v5 = true
                                                                            break
                                                                        else
                                                                            dispatch9 = if i9.Text
                                                                                ~= "APS Radar" then
                                                                                127
                                                                            else
                                                                                126
                                                                        end
                                                                    elseif dispatch9 < 127 then
                                                                        v6 = true
                                                                        break
                                                                    else
                                                                        if not (dispatch9 < 128) then
                                                                            v7 = true
                                                                            break
                                                                        end

                                                                        dispatch9 = if i9.Text ~= "LWS" then
                                                                            129
                                                                        else
                                                                            128
                                                                    end
                                                                elseif dispatch9 < 132 then
                                                                    if dispatch9 < 130 then
                                                                        dispatch9 = if i9.Text ~= "MAW" then
                                                                            131
                                                                        else
                                                                            130
                                                                    elseif dispatch9 < 131 then
                                                                        v8 = true
                                                                        break
                                                                    else
                                                                        dispatch9 = if i9.Text ~= "IRCM" then
                                                                            133
                                                                        else
                                                                            132
                                                                    end
                                                                elseif dispatch9 < 133 then
                                                                    v9 = true
                                                                    break
                                                                else
                                                                    if not (dispatch9 < 134) then
                                                                        v10 = true
                                                                        break
                                                                    end

                                                                    if i9.Text ~= "Sensor" then
                                                                        break
                                                                    else
                                                                        dispatch9 = 134
                                                                    end
                                                                end
                                                            end

                                                            if dispatchExit8 then
                                                                break
                                                            end
                                                        end

                                                        dispatch8 = 136
                                                    end
                                                elseif dispatch8 < 157 then
                                                    dispatch8 = if dispatch8 < 153 then
                                                        if dispatch8 < 151 then
                                                            if dispatch8 < 150 then
                                                                if v6 then 168 else 150
                                                            else
                                                                if i8.Name ~= "LWS" then 152 else 151
                                                        else
                                                            if dispatch8 < 152 then
                                                                if v7 then 168 else 152
                                                            else
                                                                if i8.Name ~= "MAW" then 154 else 153
                                                    else
                                                        if dispatch8 < 155 then
                                                            if dispatch8 < 154 then
                                                                if v8 then 168 else 154
                                                            else
                                                                if i8.Name ~= "IRCM" then 156 else 155
                                                        else
                                                            if dispatch8 < 156 then
                                                                if v9 then 168 else 156
                                                            else
                                                                if i8.Name == "APS" then 168 else 157
                                                elseif dispatch8 < 161 then
                                                    if dispatch8 < 159 then
                                                        if dispatch8 < 158 then
                                                            u830 = Instance.new("TextLabel")
                                                            u830.TextStrokeTransparency = 0.8
                                                            u830.AnchorPoint = Vector2.new(0, 0)
                                                            u830.BackgroundTransparency = 1
                                                            u830.BorderSizePixel = 0
                                                            u830.BackgroundColor3 = Color3.new(1, 1, 1)
                                                            u830.TextColor3 = Color3.fromRGB(200, 200, 200)
                                                            dispatch8 = if i8.Name ~= "Radar" then
                                                                165
                                                            else
                                                                158
                                                        else
                                                            dispatch8 = if i8:GetAttribute("Search") ~= true then
                                                                161
                                                            else
                                                                159
                                                        end
                                                    elseif dispatch8 < 160 then
                                                        dispatch8 = if i8:GetAttribute("Track") ~= true then
                                                            161
                                                        else
                                                            160
                                                    else
                                                        u830.Text = "Radar"
                                                        dispatch8 = 166
                                                    end
                                                elseif dispatch8 < 163 then
                                                    if dispatch8 < 162 then
                                                        dispatch8 = if i8:GetAttribute("Search") ~= true then
                                                            163
                                                        else
                                                            162
                                                    else
                                                        u830.Text = "Search Radar"
                                                        dispatch8 = 166
                                                    end
                                                elseif dispatch8 < 164 then
                                                    dispatch8 = if i8:GetAttribute("Track") ~= true then
                                                        166
                                                    else
                                                        164
                                                else
                                                    if dispatch8 < 165 then
                                                        u830.Text = "Track Radar"
                                                    else
                                                        v14 = a1.modulesAttr[k11]
                                                        u830.Text = tostring(v14)
                                                    end

                                                    dispatch8 = 166
                                                end
                                            elseif dispatch8 < 183 then
                                                if not (dispatch8 < 174) then
                                                    dispatch8 = if dispatch8 < 178 then
                                                        if dispatch8 < 176 then
                                                            if dispatch8 < 175 then
                                                                if i8.Name == "Horizontal Drive" then
                                                                    187
                                                                else
                                                                    175
                                                            else
                                                                if i8.Name == "Vertical Drive" then
                                                                    187
                                                                else
                                                                    176
                                                        else
                                                            if dispatch8 < 177 then
                                                                if i8.Name == "Cannon" then 187 else 177
                                                            else
                                                                if i8.Name == "Breech" then 187 else 178
                                                    else
                                                        if dispatch8 < 180 then
                                                            if dispatch8 < 179 then
                                                                if i8.Name == "APS" then 187 else 179
                                                            else
                                                                if i8.Name == "APS Radar" then 187 else 180
                                                        else
                                                            if dispatch8 < 181 then
                                                                if i8.Name == "Radar" then 187 else 181
                                                            else
                                                                if dispatch8 < 182 then
                                                                    if i8.Name == "Secondary" then
                                                                        187
                                                                    else
                                                                        182
                                                                else
                                                                    if i8.Name == "Battery" then 184 else 183
                                                elseif not (dispatch8 < 170) then
                                                    dispatch8 = if dispatch8 < 172 then
                                                        if dispatch8 < 171 then
                                                            if i8.Name == "LWS" then 187 else 171
                                                        else
                                                            if i8.Name == "Engine" then 187 else 172
                                                    else
                                                        if dispatch8 < 173 then
                                                            if i8.Name == "Transmission" then 187 else 173
                                                        else
                                                            if i8.Name == "Radio" then 187 else 174
                                                elseif not (dispatch8 < 168) then
                                                    dispatch8 = if dispatch8 < 169 then
                                                        if i8.Name == "IRCM" then 187 else 169
                                                    else
                                                        if i8.Name == "MAW" then 187 else 170
                                                elseif dispatch8 < 167 then
                                                    u830.Position = UDim2.new(0, 0, 0.5, 0)
                                                    u830.Size = UDim2.new(0, 0, 0.045, 0)
                                                    u830.AutomaticSize = Enum.AutomaticSize.X
                                                    u830.TextXAlignment = Enum.TextXAlignment.Left
                                                    u830.TextStrokeTransparency = 0.8
                                                    u830.TextScaled = true
                                                    u830.Font = Enum.Font.Gotham
                                                    u830.Parent = a1.moduleframe
                                                    u830.Visible = false
                                                    u830.TextStrokeColor3 = Color3.fromRGB(138, 44, 44)
                                                    u2543[u830] = i8
                                                    dispatch8 = if not (X < u830.AbsoluteSize.X) then
                                                        168
                                                    else
                                                        167
                                                else
                                                    X = u830.AbsoluteSize.X
                                                    dispatch8 = 168
                                                end
                                            elseif dispatch8 < 191 then
                                                if dispatch8 < 187 then
                                                    dispatch8 = if dispatch8 < 185 then
                                                        if dispatch8 < 184 then
                                                            if i8.Name ~= "Jammer" then 185 else 184
                                                        else
                                                            if i8:GetAttribute("TotalHealth") ~= nil then
                                                                187
                                                            else
                                                                185
                                                    else
                                                        if dispatch8 < 186 then
                                                            if not string.find(i8.Name, "Wheel") then
                                                                188
                                                            else
                                                                186
                                                        else
                                                            if not a1.wheeled then 188 else 187
                                                elseif not (dispatch8 < 189) then
                                                    dispatch8 = if dispatch8 < 190 then
                                                        if i8.Name == "Missile" then 191 else 190
                                                    else
                                                        if i8.Name ~= "Secondary" then 202 else 191
                                                elseif dispatch8 < 188 then
                                                    table.insert(shared.repairMods, i8)

                                                    dispatch8 = 202
                                                else
                                                    dispatch8 = if i8.Name == "Ammunition" then 191 else 189
                                                end
                                            elseif dispatch8 < 195 then
                                                if dispatch8 < 193 then
                                                    if dispatch8 < 192 then
                                                        dispatch8 = if i8.Name ~= "Ammunition" then
                                                            194
                                                        else
                                                            192
                                                    else
                                                        table.insert(shared.ammoracktbl, i8)

                                                        dispatch8 = if i8:GetAttribute("Blowout") ~= true then
                                                            194
                                                        else
                                                            193
                                                    end
                                                elseif dispatch8 < 194 then
                                                    table.insert(shared.repairMods, i8)

                                                    dispatch8 = 194
                                                else
                                                    dispatch8 = if i8.Name ~= "Missile" then 197 else 195
                                                end
                                            elseif dispatch8 < 197 then
                                                dispatch8 = if dispatch8 < 196 then
                                                    if #a1.secondaryMslTbl <= 12 then 197 else 196
                                                else
                                                    if not (1 < (i8:GetAttribute("MaxAmmo") or 0)) then
                                                        202
                                                    else
                                                        197
                                            elseif dispatch8 < 198 then
                                                v13 = Instance.new("Attachment", i8)
                                                v13.Name = "yok"
                                                v13.Position = Vector3.new(0, 0, 0)
                                                v14 = Instance.new("BillboardGui", v13)
                                                v14.Enabled = false
                                                v14.Size = UDim2.new(2, 0, 0.4, 0)
                                                v14.Adornee = v13
                                                v13 = Instance.new("TextLabel", v14)
                                                v13.TextStrokeTransparency = 0.8
                                                v13.BackgroundTransparency = 0.5
                                                v13.RichText = true
                                                v13.Text = "<font color=\"rgb(147,149,151)\">"
                                                    .. "Ammo"
                                                        .. "</font>"
                                                            .. ": "
                                                                .. "<font color=\"rgb(245,223,77)\">"
                                                                    .. (i8:GetAttribute("Ammo"))
                                                                        .. "/"
                                                                            .. (i8:GetAttribute("MaxAmmo"))
                                                                                .. "</font>"
                                                v13.Size = UDim2.new(1, 0, 1, 0)
                                                v13.AnchorPoint = Vector2.new(0.5, 0.5)
                                                v13.Position = UDim2.new(0.5, 0, 0.5, 0)
                                                v13.BackgroundColor3 = Color3.new(0, 0, 0)
                                                v13.Font = Enum.Font.Gotham
                                                v13.TextScaled = true
                                                v13.TextColor3 = Color3.new(1, 1, 1)
                                                v14.AlwaysOnTop = true
                                                v14 = Instance.new("UICorner", v13)
                                                v14.CornerRadius = UDim.new(0.2, 0)
                                                dispatch8 = if i8:GetAttribute("Ammo") ~= 0 then 202 else 198
                                            else
                                                if not (dispatch8 < 202) then
                                                    task.defer(function()
                                                        -- Line: 563
                                                        -- upvalues: a1 (upval), k11 (val), i8 (val), checkModules (val)
                                                        -- upvalues: u830 (ref)
                                                        local _shared = shared
                                                        _shared.modulesattrc = (a1.modulesAttr[k11]:GetAttributeChangedSignal("Health")):Connect(function()
                                                            -- Line: 564
                                                            -- upvalues: i8 (upval), a1 (upval), checkModules (upval)
                                                            -- upvalues: k11 (upval), u830 (upval)
                                                            local Attribute_3, _next_2, _shared_5, _shared_6,
                                                                ammoracktbl_2, v1, v2

                                                            if i8.Name ~= "Ammunition" then
                                                                if i8.Name == "Ammunition"
                                                                    and 0 < (i8:GetAttribute("Health")) then
                                                                    v1 = 0
                                                                    _next_2 = next
                                                                    ammoracktbl_2 = shared.ammoracktbl
                                                                    v2 = nil

                                                                    for k, v in _next_2, ammoracktbl_2, v2 do
                                                                        if 0 < (v:GetAttribute("Health") or 0) then
                                                                            Attribute_3 = v:GetAttribute("BroughtAmmo")
                                                                                or v:GetAttribute("MaxAmmo") or 0
                                                                            v1 = v1 + Attribute_3
                                                                        end
                                                                    end

                                                                    _shared_5 = shared
                                                                    _shared_5.ammobrought = math.min(v1, shared.spawnammobrought or shared.ammobrought)
                                                                    _shared_6 = shared
                                                                    _shared_6.currentammo = math.min(shared.currentammo, shared.ammobrought)
                                                                    shared.ui3.ammoTextLbl.Text = "Ammo: "
                                                                        .. shared.currentammo
                                                                            .. "/" .. shared.ammobrought

                                                                    i8:SetAttribute("CaughtFire", nil)
                                                                end
                                                            elseif (i8:GetAttribute("Health")) <= 0 then
                                                                local currentammo = shared.currentammo
                                                                local v3 = 0
                                                                local v4 = 0
                                                                local _next = next
                                                                local ammoracktbl = shared.ammoracktbl

                                                                for k3, j in _next, ammoracktbl do
                                                                    if j ~= i8
                                                                        and 0 < (j:GetAttribute("Health") or 0) then
                                                                        v3 = v3 + (j:GetAttribute("Ammo") or 0)
                                                                        v4 = v4
                                                                            + (j:GetAttribute("MaxAmmo") or 0)
                                                                    end
                                                                end

                                                                local _shared = shared
                                                                _shared.ammobrought = math.min(v4, shared.ammobrought)
                                                                local _shared_3 = shared
                                                                _shared_3.currentammo = math.clamp(math.min(v3, currentammo), 0, shared.ammobrought)
                                                                shared.ui3.ammoTextLbl.Text = "Ammo: "
                                                                    .. shared.currentammo
                                                                        .. "/" .. shared.ammobrought
                                                            elseif i8.Name == "Ammunition"
                                                                and 0 < (i8:GetAttribute("Health")) then
                                                                v1 = 0
                                                                _next_2 = next
                                                                ammoracktbl_2 = shared.ammoracktbl
                                                                v2 = nil

                                                                for k2, i in _next_2, ammoracktbl_2, v2 do
                                                                    if 0 < (i:GetAttribute("Health") or 0) then
                                                                        Attribute_3 = i:GetAttribute("BroughtAmmo")
                                                                            or i:GetAttribute("MaxAmmo") or 0
                                                                        v1 = v1 + Attribute_3
                                                                    end
                                                                end

                                                                _shared_5 = shared
                                                                _shared_5.ammobrought = math.min(v1, shared.spawnammobrought or shared.ammobrought)
                                                                _shared_6 = shared
                                                                _shared_6.currentammo = math.min(shared.currentammo, shared.ammobrought)
                                                                shared.ui3.ammoTextLbl.Text = "Ammo: "
                                                                    .. shared.currentammo
                                                                        .. "/" .. shared.ammobrought

                                                                i8:SetAttribute("CaughtFire", nil)
                                                            end

                                                            if a1.chassis:GetAttribute("Dead") ~= true then
                                                                checkModules(k11, i8, u830)
                                                            end
                                                        end)

                                                        if shared.turretConns then
                                                            table.insert(shared.turretConns, shared.modulesattrc)
                                                        end
                                                    end)

                                                    task.delay(
                                                        2,
                                                        function()
                                                            -- Line: 600
                                                            -- upvalues: a1 (upval), i8 (val), checkModules (val)
                                                            -- upvalues: k11 (val), u830 (ref), u2516 (val), u2525 (val)
                                                            local Attribute, _next, _next_2, repairInputConns,
                                                                repairMods, v1, v2

                                                            repeat
                                                                v1 = 0
                                                                _next = next
                                                                repairMods = shared.repairMods
                                                                v2 = nil

                                                                for k, v in _next, repairMods, v2 do
                                                                    if string.find(v.Name, "Wheel") then
                                                                        if 0 < (v:GetAttribute("Health")) then
                                                                            v1 = v1 + 1
                                                                        end
                                                                    elseif v.Name ~= "Ammunition" then
                                                                        if (v:GetAttribute("Health"))
                                                                            == v:GetAttribute("TotalHealth") then
                                                                            v1 = v1 + 1
                                                                        end
                                                                    elseif 0 < (v:GetAttribute("Health")) then
                                                                        v1 = v1 + 1
                                                                    end
                                                                end

                                                                if v1 == #shared.repairMods
                                                                    or shared.repairing then
                                                                    if v1 == #shared.repairMods
                                                                        or not shared.repairing then
                                                                        shared.repairing = false

                                                                        if a1.notifGuiOwn
                                                                            and a1.notifGuiOwn:FindFirstChild("RepairLabel") then
                                                                            a1.notifGuiOwn.RepairLabel:Destroy()
                                                                        end

                                                                        if a1.notifGuiOwn
                                                                            and a1.notifGuiOwn:FindFirstChild("UnRepairLabel") then
                                                                            a1.notifGuiOwn.UnRepairLabel:Destroy()
                                                                            shared.stopRep()
                                                                        end

                                                                        checkModules(k11, i8, u830)
                                                                    elseif table.find(shared.repairMods, i8) then
                                                                        a1.repairfuncs(i8)
                                                                    end
                                                                elseif not a1.notifGuiOwn:FindFirstChild("RepairLabel")
                                                                    and a1.chassis:GetAttribute("Dead") ~= true
                                                                    and not shared.onFire then
                                                                    if shared.repairInputConns then
                                                                        _next_2 = next
                                                                        repairInputConns = shared.repairInputConns

                                                                        for k2, i in _next_2, repairInputConns do
                                                                            i:Disconnect()
                                                                        end
                                                                    end

                                                                    if workspace:GetAttribute("allowrepairs")
                                                                        ~= false then
                                                                        if (a1.UserInputService:GetLastInputType())
                                                                            ~= Enum.UserInputType.Gamepad1 then
                                                                            shared.makeRepairButton(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then "Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair" else "Hold to repair", "RepairLabel")
                                                                        else
                                                                            shared.makeRepairButton("Hold <b>" .. (_G.getKeybind("repair")) .. "</b> to repair", "RepairLabel")
                                                                        end
                                                                    end
                                                                end

                                                                if shared.ui2 and a1.moduleframe then
                                                                    a1.moduleframe.Size = a1.viewportHud.listSize(shared.ui2)
                                                                    a1.viewportHud.placeList(a1.moduleframe, a1.viewportHud.listOffset(shared.ui2, a1.moduleframe))
                                                                end

                                                                if u2516[k11] then
                                                                    Attribute = a1.modulesAttr[k11]:GetAttribute("Health")

                                                                    if not (a1.modulesAttr[k11]:GetAttribute("TotalHealth")
                                                                        / 2
                                                                        <= Attribute) then
                                                                        if not ((a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                            < a1.modulesAttr[k11]:GetAttribute("TotalHealth")
                                                                                / 2) then
                                                                            if (a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                                <= 0 then
                                                                                u2525[k11] = (Color3.new(0, 0, 0))

                                                                                if u830 then
                                                                                    u830.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                                                                end
                                                                            elseif (a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                                == a1.modulesAttr[k11]:GetAttribute("TotalHealth") then
                                                                                u2525[k11] = (u2516[k11]:GetAttribute("OriginalColor"))

                                                                                if u830 then
                                                                                    u830.TextColor3 = Color3.fromRGB(200, 200, 200)
                                                                                end
                                                                            end
                                                                        elseif 0
                                                                            < (a1.modulesAttr[k11]:GetAttribute("Health")) then
                                                                            u2525[k11] = (Color3.new(1, (a1.modulesAttr[k11]:GetAttribute("Health")) / a1.modulesAttr[k11]:GetAttribute("TotalHealth") * 2, 0))

                                                                            if u830 then
                                                                                u830.TextColor3 = u2525[k11]
                                                                            end
                                                                        elseif (a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                            <= 0 then
                                                                            u2525[k11] = (Color3.new(0, 0, 0))

                                                                            if u830 then
                                                                                u830.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                                                            end
                                                                        elseif (a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                            == a1.modulesAttr[k11]:GetAttribute("TotalHealth") then
                                                                            u2525[k11] = (u2516[k11]:GetAttribute("OriginalColor"))

                                                                            if u830 then
                                                                                u830.TextColor3 = Color3.fromRGB(200, 200, 200)
                                                                            end
                                                                        end
                                                                    elseif (a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                        ~= a1.modulesAttr[k11]:GetAttribute("TotalHealth") then
                                                                        u2525[k11] = (Color3.new(((a1.modulesAttr[k11]:GetAttribute("TotalHealth")) - a1.modulesAttr[k11]:GetAttribute("Health")) / (a1.modulesAttr[k11]:GetAttribute("TotalHealth") / 2), 1, 0))

                                                                        if u830 then
                                                                            u830.TextColor3 = u2525[k11]
                                                                        end
                                                                    elseif not ((a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                        < a1.modulesAttr[k11]:GetAttribute("TotalHealth")
                                                                            / 2) then
                                                                        if (a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                            <= 0 then
                                                                            u2525[k11] = (Color3.new(0, 0, 0))

                                                                            if u830 then
                                                                                u830.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                                                            end
                                                                        elseif (a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                            == a1.modulesAttr[k11]:GetAttribute("TotalHealth") then
                                                                            u2525[k11] = (u2516[k11]:GetAttribute("OriginalColor"))

                                                                            if u830 then
                                                                                u830.TextColor3 = Color3.fromRGB(200, 200, 200)
                                                                            end
                                                                        end
                                                                    elseif 0
                                                                        < (a1.modulesAttr[k11]:GetAttribute("Health")) then
                                                                        u2525[k11] = (Color3.new(1, (a1.modulesAttr[k11]:GetAttribute("Health")) / a1.modulesAttr[k11]:GetAttribute("TotalHealth") * 2, 0))

                                                                        if u830 then
                                                                            u830.TextColor3 = u2525[k11]
                                                                        end
                                                                    elseif (a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                        <= 0 then
                                                                        u2525[k11] = (Color3.new(0, 0, 0))

                                                                        if u830 then
                                                                            u830.TextColor3 = Color3.new(0.4, 0.4, 0.4)
                                                                        end
                                                                    elseif (a1.modulesAttr[k11]:GetAttribute("Health"))
                                                                        == a1.modulesAttr[k11]:GetAttribute("TotalHealth") then
                                                                        u2525[k11] = (u2516[k11]:GetAttribute("OriginalColor"))

                                                                        if u830 then
                                                                            u830.TextColor3 = Color3.fromRGB(200, 200, 200)
                                                                        end
                                                                    end
                                                                end

                                                                task.wait(0.4)
                                                            until not a1.chassis
                                                                or a1.chassis:GetAttribute("Dead") == true
                                                                or not workspace.Vehicles:FindFirstChild(a1.chassis.Name)
                                                        end
                                                    )
                                                    break
                                                end

                                                _next_10 = next
                                                v16 = u2516
                                                v17 = nil
                                                local dispatchExit9 = nil

                                                for k13, i10 in _next_10, v16, v17 do
                                                    local dispatch10 = 199

                                                    while true do
                                                        if not (dispatch10 < 200) then
                                                            i10.Transparency = 1
                                                            break
                                                        end

                                                        if i8.Name ~= i10.Name then
                                                            break
                                                        else
                                                            dispatch10 = 200
                                                        end
                                                    end

                                                    if dispatchExit9 then
                                                        break
                                                    end
                                                end

                                                if not dispatchExit9 then end

                                                dispatch8 = 202
                                            end
                                        end

                                        if dispatchExit7 then
                                            break
                                        end
                                    end

                                    dispatch = 204
                                else
                                    function updateAmmoBBGui(a1) -- Line: 723; upvalues: u2516 (val)
                                        local v1 = (a1:GetAttributeChangedSignal("Ammo")):Connect(function()
                                            -- Line: 724
                                            -- upvalues: a1 (val), u2516 (upval)
                                            if a1:FindFirstChild("yok") then
                                                local v1 = false

                                                for k, v in pairs(shared.ammoracktbl) do
                                                    if 0 < (v:GetAttribute("Ammo")) and v == a1 then
                                                        v1 = true
                                                        break
                                                    end
                                                end

                                                if v1 then
                                                    local _next = next
                                                    local ammoracktbl = shared.ammoracktbl

                                                    for k2, i in _next, ammoracktbl do
                                                        if i ~= a1 then
                                                            i.yok.BillboardGui.TextLabel.Text = "<font color=\"rgb(147,149,151)\">"
                                                                .. "Ammo"
                                                                    .. "</font>"
                                                                        .. ": "
                                                                            .. "<font color=\"rgb(245,223,77)\">"
                                                                                .. (i:GetAttribute("Ammo"))
                                                                                    .. "/"
                                                                                        .. (i:GetAttribute("MaxAmmo"))
                                                                                            .. "</font>"
                                                        end
                                                    end
                                                end

                                                a1.yok.BillboardGui.TextLabel.Text = "<font color=\"rgb(147,149,151)\">"
                                                    .. (("%*"):format(if not v1 then "Ammo" else "Rack"))
                                                        .. "</font>"
                                                            .. ": "
                                                                .. "<font color=\"rgb(245,223,77)\">"
                                                                    .. (a1:GetAttribute("Ammo"))
                                                                        .. "/"
                                                                            .. (a1:GetAttribute("MaxAmmo"))
                                                                                .. "</font>"
                                            end

                                            if a1:GetAttribute("Ammo") == 0 then
                                                for k3, j in next, u2516 do
                                                    if (a1:GetAttribute("PartRef")) == j:GetAttribute("PartRef") then
                                                        j.Transparency = 1
                                                    end
                                                end
                                            end
                                        end)
                                        table.insert(shared.chassisConns, v1)
                                    end

                                    table.sort(
                                        shared.ammoracktbl,
                                        function(a1, a2) -- Line: 773
                                            return (a1:GetAttribute("Order")) < a2:GetAttribute("Order")
                                        end
                                    )

                                    _next_6 = next
                                    ammoracktbl = shared.ammoracktbl
                                    v11 = nil
                                    local dispatchExit10 = nil

                                    for k14, i11 in _next_6, ammoracktbl, v11 do
                                        local dispatch11 = 205

                                        while true do
                                            _shared_4 = shared
                                            _shared_4.ammobrought = _shared_4.ammobrought
                                                + i11:GetAttribute("Ammo")
                                            v9 = ((i11:GetAttributeChangedSignal("Ammo")):Connect(function()
                                                -- Line: 724
                                                -- upvalues: i11 (val), u2516 (val)
                                                if i11:FindFirstChild("yok") then
                                                    local v1 = false

                                                    for k, v in pairs(shared.ammoracktbl) do
                                                        if 0 < (v:GetAttribute("Ammo")) and v == i11 then
                                                            v1 = true
                                                            break
                                                        end
                                                    end

                                                    if v1 then
                                                        local _next = next
                                                        local ammoracktbl = shared.ammoracktbl

                                                        for k2, i in _next, ammoracktbl do
                                                            if i ~= i11 then
                                                                i.yok.BillboardGui.TextLabel.Text = "<font color=\"rgb(147,149,151)\">"
                                                                    .. "Ammo"
                                                                        .. "</font>"
                                                                            .. ": "
                                                                                .. "<font color=\"rgb(245,223,77)\">"
                                                                                    .. (i:GetAttribute("Ammo"))
                                                                                        .. "/"
                                                                                            .. (i:GetAttribute("MaxAmmo"))
                                                                                                .. "</font>"
                                                            end
                                                        end
                                                    end

                                                    i11.yok.BillboardGui.TextLabel.Text = "<font color=\"rgb(147,149,151)\">"
                                                        .. (("%*"):format(if not v1 then "Ammo" else "Rack"))
                                                            .. "</font>"
                                                                .. ": "
                                                                    .. "<font color=\"rgb(245,223,77)\">"
                                                                        .. (i11:GetAttribute("Ammo"))
                                                                            .. "/"
                                                                                .. (i11:GetAttribute("MaxAmmo"))
                                                                                    .. "</font>"
                                                end

                                                if i11:GetAttribute("Ammo") == 0 then
                                                    for k3, j in next, u2516 do
                                                        if (i11:GetAttribute("PartRef"))
                                                            == j:GetAttribute("PartRef") then
                                                            j.Transparency = 1
                                                        end
                                                    end
                                                end
                                            end))

                                            table.insert(shared.chassisConns, v9)
                                            break
                                        end

                                        if dispatchExit10 then
                                            break
                                        end
                                    end

                                    dispatch = 207
                                end
                            elseif dispatch < 213 then
                                v8 = 0
                                local dispatchExit11 = nil

                                for k15, i12 in pairs(a1.chassis.Gun:GetDescendants()) do
                                    local dispatch12 = 208

                                    while true do
                                        if not (dispatch12 < 210) then
                                            if not (dispatch12 < 211) then
                                                v8 = v8 + 1
                                                break
                                            end

                                            if i12.Parent.Name == "Missile" then
                                                break
                                            else
                                                dispatch12 = 211
                                            end
                                        elseif dispatch12 < 209 then
                                            if i12.Name ~= "GunBrick" then
                                                break
                                            else
                                                dispatch12 = 209
                                            end
                                        elseif i12.Parent.Name == "Secondary" then
                                            break
                                        else
                                            dispatch12 = 210
                                        end
                                    end

                                    if dispatchExit11 then
                                        break
                                    end
                                end

                                dispatch = 213
                            else
                                dispatch = if not v8 then 216 else 214
                            end
                        elseif dispatch < 216 then
                            if dispatch < 215 then
                                dispatch = if not (v8 > 1) then 216 else 215
                            else
                                _shared = shared
                                _shared.ammobrought = _shared.ammobrought - shared.ammobrought % v8
                                dispatch = 216
                            end
                        elseif dispatch < 217 then
                            dispatch = if not (shared.ammobrought < v8) then 218 else 217
                        else
                            shared.ammobrought = v8
                            dispatch = 218
                        end
                    elseif dispatch < 225 then
                        if dispatch < 221 then
                            if dispatch < 219 then
                                dispatch = if not u2506 then 221 else 219
                            elseif dispatch < 220 then
                                dispatch = if u2506.Name ~= "No gun" then 221 else 220
                            else
                                shared.ammobrought = 0
                                dispatch = 221
                            end
                        elseif dispatch < 223 then
                            if dispatch < 222 then
                                shared.spawnammobrought = shared.ammobrought
                                shared.currentammo = shared.ammobrought

                                a1.player.PlayerGui:FindFirstChild("ScreenGui")

                                dispatch = if not shared.ui3 then 224 else 222
                            else
                                dispatch = if not shared.ui3:FindFirstChild("ammoTextLbl") then 224 else 223
                            end
                        elseif dispatch < 224 then
                            shared.ui3.ammoTextLbl.Text = "Ammo: "
                                .. shared.currentammo .. "/" .. shared.ammobrought
                            dispatch = 224
                        else
                            v8 = a1.player.PlayerGui:FindFirstChild("ReloadCircle")
                            dispatch = if not v8 then 228 else 225
                        end
                    elseif dispatch < 231 then
                        if dispatch < 227 then
                            dispatch = if dispatch < 226 then
                                if not v8:FindFirstChild("ReloadCircleFrame") then 228 else 226
                            else
                                if not v8.ReloadCircleFrame:FindFirstChild("TextLabel") then 228 else 227
                        elseif dispatch < 228 then
                            v8.ReloadCircleFrame.TextLabel.Text = (math.min(shared.ammobrought, _G.clip))
                                .. "/" .. _G.clip
                            dispatch = 228
                        else
                            _next_7 = next
                            secondaryMslTbl = a1.secondaryMslTbl
                            v11 = nil
                            local dispatchExit12 = nil

                            for k16, i13 in _next_7, secondaryMslTbl, v11 do
                                local dispatch13 = 229

                                while true do
                                    v8 = ((i13:GetAttributeChangedSignal("Ammo")):Connect(function()
                                        -- Line: 724
                                        -- upvalues: i13 (val), u2516 (val)
                                        if i13:FindFirstChild("yok") then
                                            local v1 = false

                                            for k, v in pairs(shared.ammoracktbl) do
                                                if 0 < (v:GetAttribute("Ammo")) and v == i13 then
                                                    v1 = true
                                                    break
                                                end
                                            end

                                            if v1 then
                                                local _next = next
                                                local ammoracktbl = shared.ammoracktbl

                                                for k2, i in _next, ammoracktbl do
                                                    if i ~= i13 then
                                                        i.yok.BillboardGui.TextLabel.Text = "<font color=\"rgb(147,149,151)\">"
                                                            .. "Ammo"
                                                                .. "</font>"
                                                                    .. ": "
                                                                        .. "<font color=\"rgb(245,223,77)\">"
                                                                            .. (i:GetAttribute("Ammo"))
                                                                                .. "/"
                                                                                    .. (i:GetAttribute("MaxAmmo"))
                                                                                        .. "</font>"
                                                    end
                                                end
                                            end

                                            i13.yok.BillboardGui.TextLabel.Text = "<font color=\"rgb(147,149,151)\">"
                                                .. (("%*"):format(if not v1 then "Ammo" else "Rack"))
                                                    .. "</font>"
                                                        .. ": "
                                                            .. "<font color=\"rgb(245,223,77)\">"
                                                                .. (i13:GetAttribute("Ammo"))
                                                                    .. "/"
                                                                        .. (i13:GetAttribute("MaxAmmo"))
                                                                            .. "</font>"
                                        end

                                        if i13:GetAttribute("Ammo") == 0 then
                                            for k3, j in next, u2516 do
                                                if (i13:GetAttribute("PartRef")) == j:GetAttribute("PartRef") then
                                                    j.Transparency = 1
                                                end
                                            end
                                        end
                                    end))
                                    table.insert(shared.chassisConns, v8)
                                    break
                                end

                                if dispatchExit12 then
                                    break
                                end
                            end

                            dispatch = 231
                        end
                    elseif not (dispatch < 233) then
                        if not (dispatch < 236) then
                            a1.crew:bindEvents()

                            task.defer(function()
                                -- Line: 960
                                -- upvalues: a1 (upval), setTxtColMod (val), Sounds (val), u2543 (val)
                                local Attribute_5, Attribute_6, Attribute_7, Attribute_8, Children, Children_2,
                                    _next_2, _next_3, _shared, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
                                    v14, v15

                                repeat
                                    v1 = nil
                                    v2 = 1
                                    v8 = false
                                    v9 = nil
                                    v10 = 1
                                    v11 = false
                                    v12 = nil
                                    v13 = 1
                                    v14 = false
                                    v15 = nil
                                    v3 = 1
                                    v4 = false

                                    for k, v in next, a1.modulesAttr do
                                        if 0 < (v:GetAttribute("Health")) then
                                            if v.Name == "Ammunition" then
                                                v8 = true
                                            elseif v.Name == "Fuel Tank" then
                                                v11 = true
                                            elseif v.Name == "Radiator" then
                                                v14 = true
                                            elseif v.Name == "Secondary" then
                                                v4 = true
                                            end
                                        end
                                    end

                                    _next_2 = next
                                    v5 = nil

                                    for k2, i in _next_2, a1.modulesAttr, v5 do
                                        if 0 < (i:GetAttribute("Health")) then
                                            if i.Name ~= "Ammunition" then
                                                if i.Name ~= "Fuel Tank" then
                                                    if i.Name ~= "Radiator" then
                                                        if i.Name == "Secondary" and v4 then
                                                            v6 = v3

                                                            if not v6 then
                                                                v3 = nil
                                                            else
                                                                v7 = i:GetAttribute("Health")
                                                                Attribute_8 = i:GetAttribute("TotalHealth")

                                                                if v7 / Attribute_8 < v6 then
                                                                    v6 = v7 / Attribute_8
                                                                end

                                                                v3 = v6
                                                            end
                                                        end
                                                    elseif v14 then
                                                        v6 = v13

                                                        if not v6 then
                                                            v13 = nil
                                                        else
                                                            v7 = i:GetAttribute("Health")
                                                            Attribute_7 = i:GetAttribute("TotalHealth")

                                                            if v7 / Attribute_7 < v6 then
                                                                v6 = v7 / Attribute_7
                                                            end

                                                            v13 = v6
                                                        end
                                                    elseif i.Name == "Secondary" and v4 then
                                                        v6 = v3

                                                        if not v6 then
                                                            v3 = nil
                                                        else
                                                            v7 = i:GetAttribute("Health")
                                                            Attribute_8 = i:GetAttribute("TotalHealth")

                                                            if v7 / Attribute_8 < v6 then
                                                                v6 = v7 / Attribute_8
                                                            end

                                                            v3 = v6
                                                        end
                                                    end
                                                elseif v11 then
                                                    v6 = v10

                                                    if not v6 then
                                                        v10 = nil
                                                    else
                                                        v7 = i:GetAttribute("Health")
                                                        Attribute_6 = i:GetAttribute("TotalHealth")

                                                        if v7 / Attribute_6 < v6 then
                                                            v6 = v7 / Attribute_6
                                                        end

                                                        v10 = v6
                                                    end
                                                elseif i.Name ~= "Radiator" then
                                                    if i.Name == "Secondary" and v4 then
                                                        v6 = v3

                                                        if not v6 then
                                                            v3 = nil
                                                        else
                                                            v7 = i:GetAttribute("Health")
                                                            Attribute_8 = i:GetAttribute("TotalHealth")

                                                            if v7 / Attribute_8 < v6 then
                                                                v6 = v7 / Attribute_8
                                                            end

                                                            v3 = v6
                                                        end
                                                    end
                                                elseif v14 then
                                                    v6 = v13

                                                    if not v6 then
                                                        v13 = nil
                                                    else
                                                        v7 = i:GetAttribute("Health")
                                                        Attribute_7 = i:GetAttribute("TotalHealth")

                                                        if v7 / Attribute_7 < v6 then
                                                            v6 = v7 / Attribute_7
                                                        end

                                                        v13 = v6
                                                    end
                                                elseif i.Name == "Secondary" and v4 then
                                                    v6 = v3

                                                    if not v6 then
                                                        v3 = nil
                                                    else
                                                        v7 = i:GetAttribute("Health")
                                                        Attribute_8 = i:GetAttribute("TotalHealth")

                                                        if v7 / Attribute_8 < v6 then
                                                            v6 = v7 / Attribute_8
                                                        end

                                                        v3 = v6
                                                    end
                                                end
                                            elseif v8 then
                                                v6 = v2

                                                if not v6 then
                                                    v2 = nil
                                                else
                                                    v7 = i:GetAttribute("Health")
                                                    Attribute_5 = i:GetAttribute("TotalHealth")

                                                    if v7 / Attribute_5 < v6 then
                                                        v6 = v7 / Attribute_5
                                                    end

                                                    v2 = v6
                                                end
                                            elseif i.Name ~= "Fuel Tank" then
                                                if i.Name ~= "Radiator" then
                                                    if i.Name == "Secondary" and v4 then
                                                        v6 = v3

                                                        if not v6 then
                                                            v3 = nil
                                                        else
                                                            v7 = i:GetAttribute("Health")
                                                            Attribute_8 = i:GetAttribute("TotalHealth")

                                                            if v7 / Attribute_8 < v6 then
                                                                v6 = v7 / Attribute_8
                                                            end

                                                            v3 = v6
                                                        end
                                                    end
                                                elseif v14 then
                                                    v6 = v13

                                                    if not v6 then
                                                        v13 = nil
                                                    else
                                                        v7 = i:GetAttribute("Health")
                                                        Attribute_7 = i:GetAttribute("TotalHealth")

                                                        if v7 / Attribute_7 < v6 then
                                                            v6 = v7 / Attribute_7
                                                        end

                                                        v13 = v6
                                                    end
                                                elseif i.Name == "Secondary" and v4 then
                                                    v6 = v3

                                                    if not v6 then
                                                        v3 = nil
                                                    else
                                                        v7 = i:GetAttribute("Health")
                                                        Attribute_8 = i:GetAttribute("TotalHealth")

                                                        if v7 / Attribute_8 < v6 then
                                                            v6 = v7 / Attribute_8
                                                        end

                                                        v3 = v6
                                                    end
                                                end
                                            elseif v11 then
                                                v6 = v10

                                                if not v6 then
                                                    v10 = nil
                                                else
                                                    v7 = i:GetAttribute("Health")
                                                    Attribute_6 = i:GetAttribute("TotalHealth")

                                                    if v7 / Attribute_6 < v6 then
                                                        v6 = v7 / Attribute_6
                                                    end

                                                    v10 = v6
                                                end
                                            elseif i.Name ~= "Radiator" then
                                                if i.Name == "Secondary" and v4 then
                                                    v6 = v3

                                                    if not v6 then
                                                        v3 = nil
                                                    else
                                                        v7 = i:GetAttribute("Health")
                                                        Attribute_8 = i:GetAttribute("TotalHealth")

                                                        if v7 / Attribute_8 < v6 then
                                                            v6 = v7 / Attribute_8
                                                        end

                                                        v3 = v6
                                                    end
                                                end
                                            elseif v14 then
                                                v6 = v13

                                                if not v6 then
                                                    v13 = nil
                                                else
                                                    v7 = i:GetAttribute("Health")
                                                    Attribute_7 = i:GetAttribute("TotalHealth")

                                                    if v7 / Attribute_7 < v6 then
                                                        v6 = v7 / Attribute_7
                                                    end

                                                    v13 = v6
                                                end
                                            elseif i.Name == "Secondary" and v4 then
                                                v6 = v3

                                                if not v6 then
                                                    v3 = nil
                                                else
                                                    v7 = i:GetAttribute("Health")
                                                    Attribute_8 = i:GetAttribute("TotalHealth")

                                                    if v7 / Attribute_8 < v6 then
                                                        v6 = v7 / Attribute_8
                                                    end

                                                    v3 = v6
                                                end
                                            end
                                        end
                                    end

                                    _next_3 = next
                                    Children, Children_2 = a1.frameNotif:GetChildren()

                                    for k3, j in _next_3, Children, Children_2 do
                                        if j:IsA("TextLabel") then
                                            if j.Text == "Ammunition" then
                                                v1 = j
                                            elseif j.Text == "Fuel Tank" then
                                                v9 = j
                                            elseif j.Text == "Radiator" then
                                                v12 = j
                                            elseif j.Text == "Secondary" then
                                                v15 = j
                                            end
                                        end
                                    end

                                    if not v8 then
                                        v2 = 0
                                    end

                                    if not v11 then
                                        v10 = 0
                                    end

                                    if not v14 then
                                        v13 = 0
                                    end

                                    if not v4 then
                                        v3 = 0
                                    end

                                    if v1 then
                                        setTxtColMod(v2, v1)
                                    end

                                    if v9 then
                                        setTxtColMod(v10, v9)
                                    end

                                    if v12 then
                                        setTxtColMod(v13, v12)
                                    end

                                    if v15 then
                                        setTxtColMod(v3, v15)
                                    end

                                    shared.counterCrew = 0

                                    for k4, k5 in next, a1.crewAttr do
                                        if 0 < (k5:GetAttribute("Health")) then
                                            _shared = shared
                                            _shared.counterCrew = _shared.counterCrew + 1
                                        end
                                    end

                                    if a1.chassis:GetAttribute("Dead") == true then
                                        if shared.fkeyhb then
                                            shared.fkeyhb:Disconnect()
                                        end

                                        if shared.fkeyhb2 then
                                            shared.fkeyhb2:Disconnect()
                                        end

                                        if shared.jkeyhb then
                                            shared.jkeyhb:Disconnect()
                                        end

                                        if Sounds:FindFirstChild("eqgroup") then
                                            Sounds.eqgroup:Destroy()
                                        end

                                        if a1.player.PlayerGui:FindFirstChild("RepairGuis")
                                            and a1.player.PlayerGui.RepairGUIs:FindFirstChild("Frame") then
                                            a1.player.PlayerGui.RepairGUIs.Frame:Destroy()
                                        end

                                        if a1.notifGuiOwn:FindFirstChild("RepairLabel") then
                                            a1.notifGuiOwn.RepairLabel:Destroy()
                                        end

                                        if a1.notifGuiOwn:FindFirstChild("UnRepairLabel") then
                                            a1.notifGuiOwn.UnRepairLabel:Destroy()
                                        end
                                    end

                                    for k6, n in pairs(u2543) do
                                        if not n
                                            or not n:GetAttribute("Health")
                                            or not n:GetAttribute("TotalHealth")
                                            or not ((n:GetAttribute("Health")) < n:GetAttribute("TotalHealth")) then
                                            k6.Visible = false
                                        else
                                            k6.Visible = true
                                        end

                                        if n and n:GetAttribute("Health") then
                                            if not ((n:GetAttribute("Health")) <= 0) then
                                                k6.TextStrokeTransparency = 1
                                            else
                                                k6.TextStrokeTransparency = 0.3
                                            end
                                        end
                                    end

                                    task.wait(0.4)
                                until not a1.chassis
                                    or not workspace.Vehicles:FindFirstChild(a1.chassis.Name)
                            end)

                            a1.frameRounded.Size = UDim2.new(0, X + 20, #a1.crewAttr * 0.015, 0)
                            a1.frameRounded.Name = "CrewTextContainer"
                            v6 = a1.frameRounded:Clone()
                            v6.BackgroundTransparency = 0
                            v6.Parent = a1.notifGuiOwn
                            v6.Name = "ModuleTextContainer"
                            v6.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
                            v6.AnchorPoint = Vector2.new(0, 0.5)
                            v6.Position = UDim2.new(0, 10, 0.996 - #a1.crewAttr * 0.015 - 0.0075, 0)
                            v6.Size = UDim2.new(0, X, 0, 1)
                            v6.Visible = false
                            u416 = nil
                            u417 = nil
                            xAngle = shared.xAngle
                            yAngle = shared.yAngle
                            zAngle = shared.zAngle
                            Pivot = u2494:GetPivot()

                            u2500:GetPivot()
                            u2506:GetPivot()

                            u438 = nil
                            u439 = 0
                            u440 = false

                            function fitBoxes() -- Line: 1118; upvalues: u2494 (val), a1 (upval), u2500 (val)
                                local HullNode = u2494:FindFirstChild("HullNode")

                                if HullNode and a1.chassis and a1.hullNode then
                                    local function box(a1) -- Line: 1123
                                        local v1, v2, v3, v4, v5, v6, v7
                                        local v8 = nil
                                        local v9 = nil
                                        local v10 = nil
                                        local v11 = nil

                                        for i, j in a1, v10, v11 do
                                            v6 = j[1]
                                            v7 = j[2]
                                            v1 = v6:IsA("BasePart") and {v6} or v6:GetDescendants()
                                            v2 = nil
                                            v3 = nil

                                            for k, n in v1, v2, v3 do
                                                if n:IsA("BasePart") and n.Transparency < 1 then
                                                    v4 = n.Size / 2

                                                    for m = 0, 7 do
                                                        v5 = v7:PointToObjectSpace((n.CFrame:PointToWorldSpace((Vector3.new(if m % 2 ~= 0 then v4.X else -v4.X, if not (m % 4 < 2) then v4.Y else -v4.Y, if m >= 4 then v4.Z else -v4.Z)))))
                                                        v8 = v8 and v8:Min(v5) or v5
                                                        v9 = v9 and v9:Max(v5) or v5
                                                    end
                                                end
                                            end
                                        end

                                        local v12 = {}

                                        if v8 then
                                            local v13

                                            for i5 = 0, 7 do
                                                v13 = i5 + 1
                                                v12[v13] = (Vector3.new(if i5 % 2 ~= 0 then v9.X else v8.X, if not (i5 % 4 < 2) then v9.Y else v8.Y, if i5 >= 4 then v9.Z else v8.Z))
                                            end
                                        end

                                        return v12
                                    end

                                    local v1 = {{u2494, HullNode.CFrame}}
                                    local _next = next
                                    local track = a1.track or {}

                                    for k, v in _next, track do
                                        table.insert(
                                            v1,
                                            {v, a1.hullNode.CFrame}
                                        )
                                    end

                                    return {
                                        node = HullNode,
                                        hull = box(v1),
                                        turret = box({{u2500, u2500:GetPivot()}}),
                                    }
                                end

                                return nil
                            end

                            function fitReach(a1_2, a2) -- Line: 1165; upvalues: a1 (upval)
                                local chassis = a1.chassis
                                local CFrame_2 = a1_2.node.CFrame
                                local CFrame_3 = a1.hullNode.CFrame
                                local Position = a2.Position
                                local RightVector = a2.RightVector
                                local UpVector = a2.UpVector
                                local u12 = 0

                                local function grow(a1, a2)
                                    -- Line: 1172
                                    -- upvalues: Position (val), RightVector (val), UpVector (val), u12 (ref)
                                    local v1, v2, v3

                                    for i, j in a1 do
                                        v1 = (a2:PointToWorldSpace(j)) - Position
                                        v2 = v1:Dot(RightVector)
                                        v3 = v1:Dot(UpVector)
                                        u12 = math.max(u12, (math.sqrt(v2 * v2 + v3 * v3)))
                                    end
                                end

                                grow(a1_2.hull, CFrame_2)

                                local v1 = chassis.Turret:FindFirstChild(chassis.TurretStr.Value)

                                if v1 and v1.PrimaryPart then
                                    grow(a1_2.turret, CFrame_2 * CFrame_3:ToObjectSpace(v1.PrimaryPart.CFrame))
                                end

                                return u12
                            end

                            function stopViewport()
                                -- Line: 1187
                                -- upvalues: u439 (ref), u440 (ref), u416 (ref), u417 (ref), u2494 (val), u2500 (val)
                                -- upvalues: u2506 (val), a1 (upval)
                                u439 = u439 + 1
                                u440 = false

                                if shared.rsvpcam then
                                    shared.rsvpcam:Disconnect()

                                    shared.rsvpcam = nil
                                end

                                if u416 then
                                    u416:Destroy()

                                    u416 = nil
                                end

                                if u417 then
                                    u417:Destroy()

                                    u417 = nil
                                end

                                u2494.Parent = nil
                                u2500.Parent = nil
                                u2506.Parent = nil

                                for k, v in next, a1.trackView do
                                    v.Parent = nil
                                end
                            end

                            function startViewport()
                                -- Line: 1210
                                -- upvalues: u440 (ref), a1 (upval), u439 (ref), u416 (ref), u417 (ref), u2494 (val)
                                -- upvalues: u2500 (val), u2506 (val), Pivot (ref), u2525 (val), u2516 (val)
                                -- upvalues: RunService (val), u438 (ref), fitBoxes (val), fitReach (val)
                                if not u440
                                    and a1.chassis
                                    and a1.viewPort
                                    and a1.viewPort.Parent then
                                    u440 = true
                                    u439 = u439 + 1
                                    local u11 = u439

                                    if shared.rsvpcam then
                                        shared.rsvpcam:Disconnect()

                                        shared.rsvpcam = nil
                                    end

                                    local u21 = nil
                                    local u22 = nil
                                    local u23 = 0
                                    local u24 = 0
                                    u416 = Instance.new("Camera")
                                    u416.FieldOfView = 1
                                    u416.Parent = a1.viewPort
                                    a1.viewPort.CurrentCamera = u416
                                    local gui2 = a1.gui2 and a1.gui2:FindFirstChild("ViewportFrame")

                                    if gui2 then
                                        u417 = Instance.new("Camera")
                                        u417.FieldOfView = 1
                                        u417.Parent = gui2
                                        gui2.CurrentCamera = u417
                                    end

                                    u2494.Parent = a1.viewPort
                                    u2500.Parent = a1.viewPort
                                    u2506.Parent = a1.viewPort

                                    for k, v in next, a1.trackView do
                                        v.Parent = a1.viewPort
                                        v.Transparency = 0
                                    end

                                    Pivot = u2494:GetPivot()
                                    task.defer(function()
                                        -- Line: 1251
                                        -- upvalues: u11 (val), u439 (upval), a1 (upval), u2525 (upval), u2516 (upval)
                                        -- upvalues: u2494 (upval), u2500 (upval), u2506 (upval), Pivot (upval)
                                        local Attribute, Vehicles

                                        while task.wait(1) do
                                            if u11 ~= u439 then
                                                return
                                            end

                                            if a1.chassis and a1.chassis:IsDescendantOf(workspace) then
                                                task.spawn(function()
                                                    -- Line: 1259
                                                    -- upvalues: u2525 (upval), u2516 (upval), a1 (upval), u2494 (upval)
                                                    -- upvalues: u2500 (upval), u2506 (upval), Pivot (upval)
                                                    for k, v in next, u2525 do
                                                        u2516[k].Color = v
                                                    end

                                                    if a1.chassis:GetAttribute("Dead") ~= true then
                                                        local Vehicles = workspace.Vehicles
                                                        local Attribute = a1.player:GetAttribute("CrewChassis")
                                                            or "Chassis" .. a1.player.Name

                                                        if Vehicles:FindFirstChild(Attribute)
                                                            and not game.ReplicatedStorage.PreMatchTimer.Value
                                                            and not game.ReplicatedStorage.Intermission.Value then
                                                            local v1
                                                            u2494:PivotTo(a1.hullNode.CFrame)
                                                            u2500:PivotTo(a1.chassis.Turret[a1.chassis.TurretStr.Value].PrimaryPart.CFrame)

                                                            local Mantlet = a1.chassis.Turret[a1.chassis.TurretStr.Value]:FindFirstChild("Mantlet")
                                                            local Mantlet_2 = u2500:FindFirstChild("Mantlet")

                                                            if Mantlet and Mantlet_2 and Mantlet.PrimaryPart then
                                                                Mantlet_2:PivotTo(Mantlet.PrimaryPart.CFrame)
                                                            end

                                                            u2506:PivotTo(a1.chassis.Gun[a1.chassis.GunStr.Value].PrimaryPart.CFrame)

                                                            for k2, i in next, a1.track do
                                                                v1 = a1.trackView[k2]
                                                                v1.CFrame = u2494.PrimaryPart.CFrame:toWorldSpace((a1.chassis.HullNode.CFrame:toObjectSpace(i.CFrame)))
                                                            end

                                                            Pivot = u2494:GetPivot()
                                                        end
                                                    end
                                                end)

                                                if a1.chassis:GetAttribute("Dead") == true then
                                                    break
                                                end

                                                Vehicles = workspace.Vehicles
                                                Attribute = a1.player:GetAttribute("CrewChassis")
                                                    or "Chassis" .. a1.player.Name

                                                if not Vehicles:FindFirstChild(Attribute)
                                                    or not a1.chassis.Parent
                                                    or game.ReplicatedStorage.PreMatchTimer.Value
                                                    or game.ReplicatedStorage.Intermission.Value then
                                                    break
                                                end

                                                continue
                                            end

                                            return
                                        end
                                    end)

                                    local _shared = shared
                                    _shared.rsvpcam = RunService.Heartbeat:Connect(function(a1_2)
                                        -- Line: 1300
                                        -- upvalues: u416 (upval), a1 (upval), Pivot (upval), u438 (upval)
                                        -- upvalues: u2494 (upval), u23 (ref), u24 (ref), fitBoxes (upval), u21 (ref)
                                        -- upvalues: fitReach (upval), u22 (ref), u417 (upval)
                                        local v1, v2

                                        if not u416 then
                                            return
                                        end

                                        local v3 = Pivot
                                        v1, v2, v3 = a1.hullNode.CFrame:ToObjectSpace(v3):ToOrientation()
                                        u438 = (CFrame.new(u2494.HullNode.CFrame.Position))
                                            * CFrame.Angles(0, math.rad(shared.xAngle) + v2, 0)
                                            * CFrame.Angles((math.rad(shared.yAngle) + v1) * (1 - a1.tweenValue.Value), 0, 0)
                                            * CFrame.Angles(0, 0, (math.rad(shared.zAngle) + v3) * (1 - a1.tweenValue.Value))
                                            * CFrame.Angles(-a1.tweenValue.Value * 3.141592653589793 / 2, 0, 0)
                                        v3 = (CFrame.new(0, a1.turretOffsetY, 0)) * u438

                                        if u23 < 2 and a1.track then
                                            local v4 = os.clock()

                                            if u24 <= v4 then
                                                u23 = u23 + 1
                                                u24 = os.clock() + 1.5
                                                local success, err = pcall(fitBoxes)

                                                if success and err then
                                                    u21 = err
                                                end
                                            end
                                        end

                                        if u21 then
                                            local success_2, err_2 = pcall(fitReach, u21, v3)

                                            if success_2 and err_2 > 0 then
                                                v2 = math.clamp(err_2 * 1.06 / 0.00872686779075879, 200, 5000)
                                                u22 = u22
                                                    and u22 + (v2 - u22) * math.min(1, a1_2 * 6)
                                                    or v2
                                            end
                                        end

                                        u416.CFrame = v3 * CFrame.new(0, 0, u22 or 1500)

                                        if u417 then
                                            u417.CFrame = u416.CFrame
                                        end
                                    end)
                                end
                            end

                            a1.viewportHud.bindInfoLabels(
                                {shared.ui2, shared.ui3},
                                a1.moduleframe
                            )

                            a1.viewportHud.setProcessor(function(a1)
                                -- Line: 1335
                                -- upvalues: startViewport (val), stopViewport (val)
                                if a1 then
                                    startViewport()
                                    return
                                end

                                stopViewport()
                            end)

                            return
                        end

                        v10 = Instance.new("TextLabel", a1.frameNotif)
                        v10.AnchorPoint = Vector2.new(0, 0)
                        v10.BackgroundTransparency = 1
                        v10.BorderSizePixel = 0
                        v10.BackgroundColor3 = Color3.new(1, 1, 1)
                        v10.TextColor3 = Color3.fromRGB(0, 255, 0)
                        v10.Text = ""
                        v10.Position = UDim2.new(0, 0, 0.5, 0)
                        v10.Size = UDim2.new(0, 0, 0.015, 0)
                        v10.AutomaticSize = Enum.AutomaticSize.X
                        v10.TextXAlignment = Enum.TextXAlignment.Left
                        v10.TextStrokeTransparency = 0.8
                        v10.TextScaled = true
                        v10.Font = Enum.Font.Gotham
                        _next_8 = next
                        crewAttr = a1.crewAttr
                        v11 = nil
                        local dispatchExit13 = nil

                        for k17, i14 in _next_8, crewAttr, v11 do
                            local dispatch14 = 234

                            while true do
                                v10 = Instance.new("Attachment", i14)
                                v10.Name = "yok"
                                v10.Position = Vector3.new(0, 0, 0)
                                v7 = Instance.new("BillboardGui", v10)
                                v7.Enabled = false
                                v7.Size = UDim2.new(2, 0, 0.4, 0)
                                v7.Adornee = v10
                                v10 = Instance.new("TextLabel", v7)
                                v10.TextStrokeTransparency = 0.8
                                v10.BackgroundTransparency = 0.5
                                v10.Text = i14.Name
                                v10.Size = UDim2.new(1, 0, 1, 0)
                                v10.AnchorPoint = Vector2.new(0.5, 0.5)
                                v10.Position = UDim2.new(0.5, 0, 0.5, 0)
                                v10.BackgroundColor3 = Color3.new(0, 0, 0)
                                v10.Font = Enum.Font.Gotham
                                v10.TextScaled = true
                                v10.TextColor3 = Color3.new(1, 1, 1)
                                v7.AlwaysOnTop = true
                                v7 = Instance.new("UICorner", v10)
                                v7.CornerRadius = UDim.new(0.2, 0)
                                local u534 = Instance.new("TextLabel", a1.moduleframe)
                                u534.AnchorPoint = Vector2.new(0, 0)
                                u534.BackgroundTransparency = 1
                                u534.BorderSizePixel = 0
                                u534.BackgroundColor3 = Color3.new(1, 1, 1)
                                u534.TextColor3 = Color3.fromRGB(200, 200, 200)
                                u534.Text = tostring(a1.crewAttr[k17])
                                u534.Position = UDim2.new(0, 0, 0.5, 0)
                                u534.Size = UDim2.new(0, 0, 0.045, 0)
                                u534.AutomaticSize = Enum.AutomaticSize.X
                                u534.TextXAlignment = Enum.TextXAlignment.Left
                                u534.TextStrokeTransparency = 0.8
                                u534.TextScaled = true
                                u534.Font = Enum.Font.Gotham
                                u534.TextStrokeColor3 = Color3.fromRGB(138, 44, 44)
                                u2543[u534] = i14

                                task.defer(function()
                                    -- Line: 882
                                    -- upvalues: a1 (upval), k17 (val), i14 (val), u2520 (val), u534 (val), u2516 (val)
                                    local _shared = shared
                                    _shared.crewattrc1 = (a1.crewAttr[k17]:GetAttributeChangedSignal("Health")):Connect(function()
                                        -- Line: 883
                                        -- upvalues: i14 (upval), a1 (upval), k17 (upval), u2520 (upval), u534 (upval)
                                        -- upvalues: u2516 (upval)
                                        local v1

                                        if i14.TextureID then
                                            if (a1.crewAttr[k17]:GetAttribute("Health"))
                                                ~= a1.crewAttr[k17]:GetAttribute("TotalHealth") then
                                                v1 = u2520[k17]
                                                v1.TextureID = ""
                                            elseif (a1.crewAttr[k17]:GetAttribute("Health"))
                                                == a1.crewAttr[k17]:GetAttribute("TotalHealth") then
                                                v1 = u2520[k17]
                                                v1.TextureID = "rbxassetid://6461639740"
                                            end
                                        end

                                        local Attribute_3 = a1.crewAttr[k17]:GetAttribute("Health")

                                        if a1.crewAttr[k17]:GetAttribute("TotalHealth") / 2
                                                <= Attribute_3
                                            and (a1.crewAttr[k17]:GetAttribute("Health"))
                                                ~= a1.crewAttr[k17]:GetAttribute("TotalHealth") then
                                            v1 = u2520[k17]
                                            v1.Color = Color3.new(((a1.crewAttr[k17]:GetAttribute("TotalHealth")) - a1.crewAttr[k17]:GetAttribute("Health")) / (a1.crewAttr[k17]:GetAttribute("TotalHealth") / 2), 1, 0)
                                            u534.TextColor3 = Color3.new(((a1.crewAttr[k17]:GetAttribute("TotalHealth")) - a1.crewAttr[k17]:GetAttribute("Health")) / (a1.crewAttr[k17]:GetAttribute("TotalHealth") / 2), 1, 0)

                                            return
                                        end

                                        if (a1.crewAttr[k17]:GetAttribute("Health"))
                                                < a1.crewAttr[k17]:GetAttribute("TotalHealth") / 2
                                            and 0 < (a1.crewAttr[k17]:GetAttribute("Health")) then
                                            v1 = u2520[k17]
                                            v1.Color = Color3.new(1, (a1.crewAttr[k17]:GetAttribute("Health")) / a1.crewAttr[k17]:GetAttribute("TotalHealth") * 2, 0)
                                            u534.TextColor3 = Color3.new(1, (a1.crewAttr[k17]:GetAttribute("Health")) / a1.crewAttr[k17]:GetAttribute("TotalHealth") * 2, 0)

                                            return
                                        end

                                        if (a1.crewAttr[k17]:GetAttribute("Health")) <= 0 then
                                            v1 = u2520[k17]
                                            v1.Color = Color3.new(0, 0, 0)
                                            u534.TextColor3 = Color3.new(0.4, 0.4, 0.4)

                                            return
                                        end

                                        if (a1.crewAttr[k17]:GetAttribute("Health"))
                                            == a1.crewAttr[k17]:GetAttribute("TotalHealth") then
                                            v1 = u2520[k17]
                                            v1.Color = u2516[k17]:GetAttribute("OriginalColor")
                                            v1 = a1.crewAttr[k17]
                                            v1.Color = u2516[k17]:GetAttribute("OriginalColor")
                                            u534.TextColor3 = Color3.fromRGB(200, 200, 200)
                                        end
                                    end)

                                    if shared.turretConns then
                                        table.insert(shared.turretConns, shared.crewattrc1)
                                    end

                                    return nil
                                end)
                                break
                            end

                            if dispatchExit13 then
                                break
                            end
                        end

                        dispatch = 236
                    elseif dispatch < 232 then
                        ammoTextLbl = shared.ui3:WaitForChild("ammoTextLbl")
                        ammoTextLbl.Text = "Ammo: "
                            .. shared.currentammo .. "/" .. shared.ammobrought
                        dispatch = if not shared.spdlbl then 233 else 232
                    else
                        shared.spdlbl.Parent = shared.ui3
                        dispatch = 233
                    end
                end
            end
        )
    end,
}