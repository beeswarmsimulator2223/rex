-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Gun["155mm XM297E2"].Config.GunControls.Fire
-- Decompile time: 83.17 ms

local v1 = {}
game:GetService("CollectionService")

local Trajectory = game:GetService("ReplicatedStorage"):WaitForChild("VehicleModuleScripts"):WaitForChild("Trajectory")
require(Trajectory:WaitForChild("IR"))

local function firePitch() -- Line: 10
    return shared.qtune and shared.qtune.pitch or 1
end

local function fireVolume() -- Line: 14
    return shared.qtune and shared.qtune.volume or 1
end

local function fireSound() -- Line: 18
    return shared.qfiresound
end

function v1.init(a1) -- Line: 22
    local u3 = a1.origReloadTime / a1.reloadMultActual
    a1.irlm_ = require(script:WaitForChild("IRLock"))
    a1.irlm = nil

    function a1.getSecondaryATGMSalvoDelay() -- Line: 28; upvalues: a1 (val)
        local GunBrick, turretModel, turretModel_2

        for k, v in next, a1.secondaryMissileTbl do
            if 0 < (v:GetAttribute("Ammo")) and a1.secondaryMissileTblReload[k] == false then
                GunBrick = v:FindFirstChild("GunBrick")

                if GunBrick
                    and GunBrick:FindFirstChild("AssignedTo")
                    and GunBrick.AssignedTo.Value
                    and GunBrick.AssignedTo.Value:GetAttribute("Health")
                    and (GunBrick.AssignedTo.Value:GetAttribute("Health")) <= 0 then
                    continue
                end

                if not a1.turretModel then
                    turretModel_2 = a1.hullModel
                else
                    turretModel = a1.turretModel
                    turretModel_2 = v:IsDescendantOf(turretModel) and a1.turretModel
                        or a1.hullModel
                end

                return turretModel_2 and turretModel_2:GetAttribute("SalvoInterval") or 0.3
            end
        end

        return 0.3
    end

    function a1.fireSecondaryATGM(a1_2) -- Line: 45; upvalues: a1 (val)
        local ATGMType, ATGMType_2, Attribute_3, Attribute_6, Children, Children_2, Config, Deploy, Folder, GunBrick,
            GunBrick_2, LookVector, Position, ReplicatorGunFX, Trajectory, Value, _next, _next_2, bestpos, chassis,
            gravity, lockedobj, pitch, secondaryMissileTbl, shellspeed, trackedTargetOffset, u12, u230, u719, v1, v2,
            v3, v4, v5, v6, v7, v8, v9, volume
        local dispatch = 0

        while true do
            if dispatch < 54 then
                if dispatch < 31 then
                    if dispatch < 20 then
                        if dispatch < 5 then
                            if dispatch < 2 then
                                if not (dispatch < 1) then
                                    return
                                end

                                dispatch = if not _G.controllingdrone then 2 else 1
                            elseif dispatch < 3 then
                                dispatch = if a1.chassis:GetAttribute("Dead") == true then 4 else 3
                            else
                                if not (dispatch < 4) then
                                    return
                                end

                                dispatch = if not (shared.gunnerMult <= 0) then 5 else 4
                            end
                        elseif dispatch < 17 then
                            if dispatch < 15 then
                                u12 = 0
                                _next = next
                                secondaryMissileTbl = a1.secondaryMissileTbl
                                v8 = nil
                                local dispatchExit = nil

                                for k7, m in _next, secondaryMissileTbl, v8 do
                                    local dispatch2 = 6

                                    while true do
                                        if dispatch2 < 10 then
                                            if dispatch2 < 8 then
                                                if dispatch2 < 7 then
                                                    if not (0 < (m:GetAttribute("Ammo"))) then
                                                        break
                                                    else
                                                        dispatch2 = 7
                                                    end
                                                elseif a1.secondaryMissileTblReload[k7] ~= false then
                                                    break
                                                else
                                                    dispatch2 = 8
                                                end
                                            elseif dispatch2 < 9 then
                                                GunBrick_2 = a1.secondaryMissileTbl[k7]:FindFirstChild("GunBrick")
                                                dispatch2 = if not GunBrick_2 then 13 else 9
                                            else
                                                dispatch2 = if not GunBrick_2:FindFirstChild("AssignedTo") then
                                                    13
                                                else
                                                    10
                                            end
                                        elseif dispatch2 < 12 then
                                            dispatch2 = if dispatch2 < 11 then
                                                if not GunBrick_2.AssignedTo.Value then 13 else 11
                                            else
                                                if not GunBrick_2.AssignedTo.Value:GetAttribute("Health") then
                                                    13
                                                else
                                                    12
                                        else
                                            if not (dispatch2 < 13) then
                                                u12 = m:GetAttribute("Order")
                                                dispatchExit = 15
                                                break
                                            end

                                            if (GunBrick_2.AssignedTo.Value:GetAttribute("Health")) <= 0 then
                                                break
                                            else
                                                dispatch2 = 13
                                            end
                                        end
                                    end

                                    if dispatchExit then
                                        break
                                    end
                                end

                                if not dispatchExit then end

                                dispatch = 15
                            else
                                if not (dispatch < 16) then
                                    return
                                end

                                dispatch = if u12 ~= 0 then 17 else 16
                            end
                        elseif dispatch < 18 then
                            GunBrick = a1.secondaryMissileTbl[u12].GunBrick
                            Deploy = a1.secondaryMissileTbl[u12]:FindFirstAncestor("Deploy")
                            dispatch = if not Deploy then 20 else 18
                        else
                            if not (dispatch < 19) then
                                return
                            end

                            dispatch = if Deploy:GetAttribute("FullyDeployed") == true then 20 else 19
                        end
                    elseif dispatch < 25 then
                        if dispatch < 22 then
                            if dispatch < 21 then
                                Folder = GunBrick.Parent.Config.Shells:FindFirstChildWhichIsA("Folder")
                                ATGMType_2 = Folder:FindFirstChild("ATGMType")
                                dispatch = if not ATGMType_2 then 22 else 21
                            else
                                ATGMType_2 = game.ReplicatedStorage.VehicleModuleScripts.ATGMTypes[Folder.ATGMType.Value]
                                dispatch = 22
                            end
                        elseif dispatch < 23 then
                            Attribute_3 = ATGMType_2
                            dispatch = if not Attribute_3 then 24 else 23
                        elseif dispatch < 24 then
                            Attribute_3 = ATGMType_2:GetAttribute("SeekerType")
                            dispatch = 24
                        else
                            dispatch = if Attribute_3 == "ARH" then 26 else 25
                        end
                    elseif dispatch < 28 then
                        dispatch = if dispatch < 26 then
                            if Attribute_3 ~= "SARH" then 29 else 26
                        else
                            if dispatch < 27 then
                                if not shared.isTracking then 28 else 27
                            else
                                if shared.trackedTarget then 29 else 28
                    elseif dispatch < 29 then
                        warn("Cannot fire " .. Attribute_3 .. " missile: No radar lock detected")
                        return
                    else
                        dispatch = if dispatch < 30 then
                            if not ATGMType_2 then 37 else 30
                        else
                            if ATGMType_2:GetAttribute("SeekerType") ~= "TV" then 37 else 31
                    end
                elseif dispatch < 42 then
                    if dispatch < 36 then
                        if dispatch < 33 then
                            dispatch = if dispatch < 32 then
                                if not a1.irlm then 34 else 32
                            else
                                if not a1.irlm.locked then 34 else 33
                        elseif dispatch < 34 then
                            dispatch = if a1.irlm.lockedobj then 35 else 34
                        elseif dispatch < 35 then
                            warn("Cannot fire TV missile: No lock (target out of FoV or conditions unfavourable)")
                            return
                        else
                            dispatch = if not ((require(game.ReplicatedStorage.VehicleModuleScripts.TrajectoryShared).calculateTVLockQuality(ATGMType_2, a1.irlm.lockedobj))
                                < 0.01) then
                                37
                            else
                                36
                        end
                    elseif dispatch < 39 then
                        if dispatch < 37 then
                            warn("Cannot fire TV missile: Lock quality below threshold")
                            return
                        else
                            dispatch = if dispatch < 38 then
                                if a1.salvo.of(u12) then 44 else 38
                            else
                                if u12 ~= #a1.secondaryMissileTbl then 44 else 39
                        end
                    else
                        dispatch = if dispatch < 40 then
                            if not (1 < (a1.secondaryMissileTbl[1]:GetAttribute("MaxAmmo"))) then 44 else 40
                        else
                            if dispatch < 41 then
                                if a1.secondaryATGMReloaded ~= true then 44 else 41
                            else
                                if a1.secondaryMissileTbl[u12]:GetAttribute("Ammo") == 1 then 44 else 42
                    end
                elseif dispatch < 48 then
                    if dispatch < 45 then
                        if dispatch < 43 then
                            dispatch = if GunBrick:GetAttribute("irlock") then 44 else 43
                        elseif dispatch < 44 then
                            game.ReplicatedStorage.yonkshoo:FireServer()

                            a1.secondaryATGMReloaded = false
                            dispatch = 44
                        else
                            dispatch = if not a1.irlm then 47 else 45
                        end
                    elseif dispatch < 46 then
                        dispatch = if a1.irlm.gb == GunBrick then 47 else 46
                    elseif dispatch < 47 then
                        a1.irlm:stop()

                        a1.irlm = nil
                        dispatch = 47
                    else
                        dispatch = if not GunBrick:GetAttribute("irlock") then 53 else 48
                    end
                elseif dispatch < 51 then
                    if dispatch < 49 then
                        dispatch = if GunBrick:GetAttribute("warm") then 53 else 49
                    elseif dispatch < 50 then
                        dispatch = if GunBrick:GetAttribute("warming") then 53 else 50
                    else
                        GunBrick:SetAttribute("warming", true)

                        u230 = a1.irlm_.new(a1, GunBrick)
                        a1.irlm = u230
                        ATGMType = Folder:FindFirstChild("ATGMType")
                        dispatch = if not ATGMType then 52 else 51
                    end
                elseif dispatch < 52 then
                    ATGMType = game.ReplicatedStorage.VehicleModuleScripts.ATGMTypes[Folder.ATGMType.Value]
                    dispatch = 52
                elseif dispatch < 53 then
                    u230.shellreference = ATGMType
                    u230:beginlock()

                    task.spawn(function()
                        -- Line: 116
                        -- upvalues: ATGMType (val), GunBrick (val), u230 (val), a1 (upval)
                        local v1
                        local v2 = ATGMType:GetAttribute("WarmupTime") or 3
                        local Attribute = ATGMType:GetAttribute("SeekerType")

                        if Attribute ~= "ARH" and Attribute ~= "SARH" then
                            task.wait(v2)

                            if a1.irlm ~= u230 then
                                return
                            end

                            GunBrick:SetAttribute("warm", true)

                            if Attribute == "ARH" or Attribute == "SARH" then
                                v1 = task.spawn(function() -- Line: 143; upvalues: GunBrick (upval), u230 (upval)
                                    while GunBrick:GetAttribute("warm") do
                                        if u230.scanning then
                                            break
                                        end

                                        if shared.isTracking and shared.trackedTarget then
                                            task.wait(0.1)
                                            continue
                                        end

                                        warn("Radar lock lost while armed - canceling")
                                        GunBrick:SetAttribute("warm", false)
                                        u230:stop()

                                        return
                                    end
                                end)
                                table.insert(u230.tasks, v1)
                            end

                            return
                        end

                        v1 = 0

                        while v1 < v2 do
                            if shared.isTracking and shared.trackedTarget then
                                task.wait(0.1)

                                v1 = v1 + 0.1
                                continue
                            end

                            warn("Radar lock lost during warmup - canceling")
                            GunBrick:SetAttribute("warming", false)
                            GunBrick:SetAttribute("warm", false)
                            u230:stop()

                            return
                        end

                        if a1.irlm ~= u230 then
                            return
                        end

                        GunBrick:SetAttribute("warm", true)

                        if Attribute == "ARH" or Attribute == "SARH" then
                            v1 = task.spawn(function() -- Line: 143; upvalues: GunBrick (upval), u230 (upval)
                                while GunBrick:GetAttribute("warm") do
                                    if u230.scanning then
                                        break
                                    end

                                    if shared.isTracking and shared.trackedTarget then
                                        task.wait(0.1)
                                        continue
                                    end

                                    warn("Radar lock lost while armed - canceling")
                                    GunBrick:SetAttribute("warm", false)
                                    u230:stop()

                                    return
                                end
                            end)
                            table.insert(u230.tasks, v1)
                        end
                    end)

                    dispatch = 53
                else
                    dispatch = if not GunBrick:GetAttribute("irlock") then 56 else 54
                end
            elseif dispatch < 79 then
                if dispatch < 65 then
                    if dispatch < 59 then
                        if dispatch < 56 then
                            if not (dispatch < 55) then
                                return
                            end

                            dispatch = if GunBrick:GetAttribute("warm") then 56 else 55
                        else
                            dispatch = if dispatch < 57 then
                                if not GunBrick:GetAttribute("irlock") then 60 else 57
                            else
                                if dispatch < 58 then
                                    if not a1.irlm then 59 else 58
                                else
                                    if a1.irlm.lockedobj then 60 else 59
                        end
                    elseif dispatch < 62 then
                        if dispatch < 60 then
                            return
                        else
                            dispatch = if dispatch < 61 then
                                if not GunBrick:GetAttribute("irlock") then 64 else 61
                            else
                                if not a1.irlm then 64 else 62
                        end
                    elseif dispatch < 63 then
                        dispatch = if not a1.irlm.jammed then 64 else 63
                    elseif dispatch < 64 then
                        return
                    else
                        Config = GunBrick.Parent.Config
                        shared.randomRot = math.random(0, 1)
                        dispatch = if shared.randomRot ~= 0 then 66 else 65
                    end
                elseif dispatch < 73 then
                    if dispatch < 70 then
                        if dispatch < 66 then
                            shared.randomRot = -1
                            dispatch = 66
                        else
                            LookVector = GunBrick.CFrame.LookVector
                            Position = GunBrick.Parent.CFrame.Position

                            a1.playFireSound(GunBrick)
                            a1.shakeModule.ShakeCam(Config.GunCaliber.Value, 0)

                            v9 = a1.ShakeCalculator.calculateShakeGunFX(Config.GunCaliber.Value, GunBrick.Position)
                            a1.FreeCamShake:Fire(v9.intensity, v9.roughness, v9.fadeIn, v9.fadeOut)

                            v9 = {}
                            _next_2 = next
                            Children, Children_2 = workspace.Vehicles:GetChildren()
                            local dispatchExit2 = nil

                            for k8, i5 in _next_2, Children, Children_2 do
                                local dispatch3 = 67

                                while true do
                                    if not (dispatch3 < 68) then
                                        table.insert(v9, i5)
                                        break
                                    end

                                    if not a1.isDifferentTeamOrStudio(i5) then
                                        break
                                    else
                                        dispatch3 = 68
                                    end
                                end

                                if dispatchExit2 then
                                    break
                                end
                            end

                            dispatch = 70
                        end
                    elseif dispatch < 71 then
                        lockedobj, _, v1 = a1.aimedObj(Folder)
                        dispatch = if not a1.irlm then 85 else 71
                    else
                        dispatch = if dispatch < 72 then
                            if not GunBrick:GetAttribute("irlock") then 85 else 72
                        else
                            if not a1.irlm.lockedobj then 85 else 73
                    end
                elseif dispatch < 76 then
                    if dispatch < 74 then
                        lockedobj = a1.irlm.lockedobj
                        lockedobj:SetAttribute("irlocked", true)

                        dispatch = if not shared.isTracking then 76 else 74
                    elseif dispatch < 75 then
                        dispatch = if shared.trackedTargetOffsetFor ~= lockedobj then 76 else 75
                    else
                        trackedTargetOffset = shared.trackedTargetOffset
                        dispatch = if trackedTargetOffset then 77 else 76
                    end
                elseif dispatch < 77 then
                    trackedTargetOffset = nil
                    dispatch = 77
                elseif dispatch < 78 then
                    bestpos = trackedTargetOffset
                    dispatch = if bestpos then 79 else 78
                else
                    bestpos = a1.irlm.bestpos
                    dispatch = 79
                end
            elseif dispatch < 90 then
                if dispatch < 84 then
                    if dispatch < 81 then
                        if dispatch < 80 then
                            v1 = lockedobj.CFrame:ToObjectSpace((CFrame.new(bestpos)))
                            a1.irlm:stop()

                            a1.irlm.lockedobj = nil
                            dispatch = if a1.salvo.of(u12) then 85 else 80
                        else
                            dispatch = if u12 ~= #a1.secondaryMissileTbl then 85 else 81
                        end
                    else
                        dispatch = if dispatch < 82 then
                            if not (1 < (a1.secondaryMissileTbl[1]:GetAttribute("MaxAmmo"))) then 85 else 82
                        else
                            if dispatch < 83 then
                                if a1.secondaryATGMReloaded ~= true then 85 else 83
                            else
                                if a1.secondaryMissileTbl[u12]:GetAttribute("Ammo") == 1 then 85 else 84
                    end
                elseif dispatch < 87 then
                    if dispatch < 85 then
                        game.ReplicatedStorage.yonkshoo:FireServer()

                        a1.secondaryATGMReloaded = false
                        dispatch = 85
                    elseif dispatch < 86 then
                        GunBrick:SetAttribute("warming", false)
                        GunBrick:SetAttribute("warm", false)
                        a1.ejectShell(a1.secondaryEjectTbl, Config.GunCaliber.Value, Folder, GunBrick)

                        Trajectory = a1.Trajectory.Trajectory
                        chassis = a1.chassis
                        v2 = LookVector
                        v4 = Folder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)
                        dispatch = if not shared.qtune then 87 else 86
                    else
                        shellspeed = shared.qtune.shellspeed
                        dispatch = if shellspeed then 88 else 87
                    end
                elseif dispatch < 88 then
                    shellspeed = 1
                    dispatch = 88
                elseif dispatch < 89 then
                    v3 = v4 * shellspeed
                    v4 = Position
                    Value = Config.GunCaliber.Value
                    v7 = Folder.BulletGravity.Value * workspace.Gravity / 35
                    dispatch = if not shared.qtune then 90 else 89
                else
                    gravity = shared.qtune.gravity
                    dispatch = if gravity then 91 else 90
                end
            elseif dispatch < 96 then
                if dispatch < 93 then
                    if dispatch < 91 then
                        gravity = 1
                        dispatch = 91
                    elseif dispatch < 92 then
                        v6 = v7 * gravity
                        Attribute_6 = a1.chassis.HullNode:GetAttribute("SyncVel")
                        dispatch = if Attribute_6 then 93 else 92
                    else
                        Attribute_6 = a1.chassis.HullNode.AssemblyLinearVelocity
                        dispatch = 93
                    end
                elseif dispatch < 94 then
                    Trajectory(chassis, v2, v3, v4, Value, v6, Attribute_6, Folder.Penetration.Value, GunBrick.Orientation, false, Folder, GunBrick, v9, "Missile", lockedobj, v1, a1.irlm)

                    v1 = a1.backblast(a1.secondaryMissileTbl[u12])
                    ReplicatorGunFX = game.ReplicatedStorage.ReplicatorGunFX
                    v2 = GunBrick
                    v3 = a1.chassis.Gun:FindFirstChild(a1.chassis.GunStr.Value)
                    v4 = a1_2
                    v5 = v1
                    v6 = Folder
                    v7 = nil
                    dispatch = if not shared.qtune then 95 else 94
                elseif dispatch < 95 then
                    pitch = shared.qtune.pitch
                    dispatch = if pitch then 96 else 95
                else
                    pitch = 1
                    dispatch = 96
                end
            elseif not (dispatch < 99) then
                if not (dispatch < 100) then
                    if dispatch < 101 then
                        return
                    end

                    u719 = a1.secondaryMissileTbl[u12]
                    task.delay(
                        (tonumber((u719:GetAttribute("ReplenishTime"))) or 10) + (tonumber(a1.reloadTime) or 10),
                        function() -- Line: 223; upvalues: a1 (upval), u12 (ref), u719 (val)
                            if a1.secondaryMissileTbl[u12] == u719 then
                                a1.secondaryMissileTblReload[u12] = false
                            end
                        end
                    )

                    return
                end

                ReplicatorGunFX:FireServer(v2, v3, v4, v5, v6, v7, pitch, volume, shared.qfiresound)

                a1.secondaryMissileTblReload[u12] = true
                dispatch = if not a1.salvo.spent(u12, true) then 101 else 100
            elseif dispatch < 97 then
                dispatch = if not shared.qtune then 98 else 97
            elseif dispatch < 98 then
                volume = shared.qtune.volume
                dispatch = if volume then 99 else 98
            else
                volume = 1
                dispatch = 99
            end
        end
    end

    function a1.fireSecondary(a1_2, a2) -- Line: 230; upvalues: a1 (val)
        local Children, Children_2, Config, Folder, LookVector, Position, Value, Value_2, _next, crewRole, u276, v1,
            v2, v3, v4, v5, v6, v7
        local v8 = a1.chassis.Turret[a1.chassis.TurretStr.Value]
        local v9 = ""
        local GunBrick = a1_2.GunBrick

        if GunBrick
            and GunBrick:FindFirstChild("AssignedTo")
            and GunBrick.AssignedTo.Value
            and GunBrick.AssignedTo.Value:GetAttribute("Health")
            and (GunBrick.AssignedTo.Value:GetAttribute("Health")) <= 0 then
            return
        end

        if not a1_2:IsDescendantOf(v8.Mantlet) and not a1_2:IsDescendantOf(a1.chassis.Gun) then
            if a1_2:IsDescendantOf(v8.Turret)
                and a1_2.Position.Y - v8.PrimaryPart.Position.Y <= 2.5 then
                if shared.gunnerMult <= 0 then
                    return
                end

                _, v4 = GunBrick.CFrame:ToObjectSpace(workspace.CurrentCamera.CFrame):ToOrientation()

                if not a1.clipReloading[a1_2]
                    and not a1.reloadingGuns[a1_2]
                    and a1.overheatGuns[a1_2]
                    and not a1.overheatGuns[a1_2][2]
                    and not ((a1_2:GetAttribute("Ammo")) <= 0)
                    and not ((a1_2:GetAttribute("Health")) <= 0) then
                    if 25 < (math.deg((math.abs(v4)))) and not shared.cPressed then
                        return
                    end

                    if a1.chassis:GetAttribute("Dead") ~= true then
                        v5 = a1.overheatGuns[a1_2][1]

                        if v5 > 360 then
                            v5 = a1.overheatGuns[a1_2]
                            v5[2] = true

                            task.delay(
                                10,
                                function() -- Line: 257; upvalues: a1 (upval), a1_2 (val)
                                    local v1 = a1.overheatGuns[a1_2]
                                    v1[2] = false
                                end
                            )
                        end

                        Folder = GunBrick.Parent.Config.Shells:FindFirstChildWhichIsA("Folder")
                        Config = a1_2.Config
                        Value_2 = Config.ReloadTime.Value
                        LookVector = GunBrick.CFrame.LookVector
                        Value = Config.GunCaliber.Value
                        a1.reloadingGuns[a1_2] = true
                        v6 = a1.overheatGuns[a1_2]
                        v6[1] = v6[1]
                            + math.clamp(Value, 25, (1 / 0)) ^ 1.5 / 15
                                * Config.OverheatMult.Value
                        v6 = 2 / Config.Accuracy.Value
                            / ((a1_2:GetAttribute("Health")) / a1_2:GetAttribute("TotalHealth") * 0.8 + 0.2)
                                ^ 2
                        v7 = math.rad((math.random(-v6 * 10000, v6 * 10000)) / 10000)
                        v1 = math.rad((math.random(-180, 180)))
                        v1 = (CFrame.new(Vector3.new(0, 0, 0), LookVector))
                            * CFrame.Angles(0, 0, v1)
                        v8 = v1 * CFrame.Angles(0, v7, 0).LookVector
                        Position = (GunBrick.CFrame * CFrame.new(0, 0, 2)).Position

                        a1.gunFX(Folder, a2)
                        a1.playFireSound(GunBrick)
                        a1.ejectShell(a1.secondaryEjectTbl, Value, Folder, GunBrick)

                        if Folder.Name ~= "ATGM" then
                            task.spawn(function() -- Line: 278; upvalues: Config (val), GunBrick (val), a1 (upval)
                                local v1 = -Config.RecoilForce.Value
                                    * GunBrick.CFrame.LookVector
                                    / 15
                                local v2 = v1 * (shared.qtune and shared.qtune.recoil or 1)

                                a1.chassis.HullNode:ApplyImpulse(v2)
                                a1.chassis.HullNode:ApplyAngularImpulse(a1.chassis.HullNode.CFrame.RightVector * (v2.Magnitude * 0))
                            end)
                        end

                        if a1_2 and a1_2:FindFirstChild("Recoil") then
                            u276 = a1_2:FindFirstChild("Recoil")
                            crewRole = shared.crewRole
                                and require(game.ReplicatedStorage.VehicleModuleScripts.CrewWelds)
                            v2 = crewRole and crewRole.get(a1.chassis, false)

                            if v2 then
                                crewRole.recoil(v2, a1_2, Config.RecoilLength.Value, Value)
                            elseif u276 then
                                task.spawn(function() -- Line: 293; upvalues: u276 (val), Config (val), Value (val)
                                    (game:GetService("TweenService")):Create(
                                        u276,
                                        TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                        {TargetPosition = -Config.RecoilLength.Value}
                                    ):Play()

                                    task.wait(0.05)

                                    ;(game:GetService("TweenService")):Create(
                                        u276,
                                        TweenInfo.new(Value / 200, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                        {TargetPosition = 0}
                                    ):Play()
                                end)
                            end
                        end

                        a1.shakeModule.ShakeCam(Config.GunCaliber.Value, 1)

                        v1 = {}
                        _next = next
                        Children, Children_2 = workspace.Vehicles:GetChildren()

                        for k, v in _next, Children, Children_2 do
                            if a1.isDifferentTeamOrStudio(v) then
                                table.insert(v1, v)
                            end
                        end

                        v2, _, v3 = a1.aimedObj(Folder)
                        a1.Trajectory.Trajectory(a1.chassis, v8, Folder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1) * (shared.qtune and shared.qtune.shellspeed or 1), Position, Config.GunCaliber.Value, Folder.BulletGravity.Value * workspace.Gravity / 35 * (shared.qtune and shared.qtune.gravity or 1), a1.chassis.HullNode:GetAttribute("SyncVel") or a1.chassis.HullNode.AssemblyLinearVelocity, Folder.Penetration.Value, GunBrick.Orientation, false, Folder, GunBrick, v1, "Coax", v2, v3)
                        game.ReplicatedStorage.ReplicatorGunFX:FireServer(GunBrick, a1_2, Folder.Name, nil, Folder, nil, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)

                        task.defer(function() -- Line: 313; upvalues: a1_2 (val), GunBrick (val), a1 (upval)
                            a1_2:SetAttribute("Ammo", (a1_2:GetAttribute("Ammo")) - 1)
                            task.wait(GunBrick.Parent.Config.ReloadTime.Value)

                            a1.reloadingGuns[a1_2] = nil
                        end)

                        return
                    end
                end

                return
            end

            if 2.5 < a1_2.Position.Y - v8.PrimaryPart.Position.Y then
                if a1.hasCommander and shared.commanderMult <= 0 then
                    return
                end

                if not a1.hasCommander and shared.gunnerMult <= 0 then
                    return
                end

                _, v4 = GunBrick.CFrame:ToObjectSpace(workspace.CurrentCamera.CFrame):ToOrientation()

                if not a1.clipReloading[a1_2]
                    and not a1.reloadingGuns[a1_2]
                    and a1.overheatGuns[a1_2]
                    and not a1.overheatGuns[a1_2][2]
                    and not ((a1_2:GetAttribute("Ammo")) <= 0)
                    and not ((a1_2:GetAttribute("Health")) <= 0) then
                    if 25 < (math.deg((math.abs(v4)))) and not shared.cPressed then
                        return
                    end

                    if a1.chassis:GetAttribute("Dead") ~= true then
                        v5 = a1.overheatGuns[a1_2][1]

                        if v5 > 360 then
                            v5 = a1.overheatGuns[a1_2]
                            v5[2] = true

                            task.delay(
                                10,
                                function() -- Line: 257; upvalues: a1 (upval), a1_2 (val)
                                    local v1 = a1.overheatGuns[a1_2]
                                    v1[2] = false
                                end
                            )
                        end

                        Folder = GunBrick.Parent.Config.Shells:FindFirstChildWhichIsA("Folder")
                        Config = a1_2.Config
                        Value_2 = Config.ReloadTime.Value
                        LookVector = GunBrick.CFrame.LookVector
                        Value = Config.GunCaliber.Value
                        a1.reloadingGuns[a1_2] = true
                        v6 = a1.overheatGuns[a1_2]
                        v6[1] = v6[1]
                            + math.clamp(Value, 25, (1 / 0)) ^ 1.5 / 15
                                * Config.OverheatMult.Value
                        v6 = 2 / Config.Accuracy.Value
                            / ((a1_2:GetAttribute("Health")) / a1_2:GetAttribute("TotalHealth") * 0.8 + 0.2)
                                ^ 2
                        v7 = math.rad((math.random(-v6 * 10000, v6 * 10000)) / 10000)
                        v1 = math.rad((math.random(-180, 180)))
                        v1 = (CFrame.new(Vector3.new(0, 0, 0), LookVector))
                            * CFrame.Angles(0, 0, v1)
                        v8 = v1 * CFrame.Angles(0, v7, 0).LookVector
                        Position = (GunBrick.CFrame * CFrame.new(0, 0, 2)).Position

                        a1.gunFX(Folder, a2)
                        a1.playFireSound(GunBrick)
                        a1.ejectShell(a1.secondaryEjectTbl, Value, Folder, GunBrick)

                        if Folder.Name ~= "ATGM" then
                            task.spawn(function() -- Line: 278; upvalues: Config (val), GunBrick (val), a1 (upval)
                                local v1 = -Config.RecoilForce.Value
                                    * GunBrick.CFrame.LookVector
                                    / 15
                                local v2 = v1 * (shared.qtune and shared.qtune.recoil or 1)

                                a1.chassis.HullNode:ApplyImpulse(v2)
                                a1.chassis.HullNode:ApplyAngularImpulse(a1.chassis.HullNode.CFrame.RightVector * (v2.Magnitude * 0))
                            end)
                        end

                        if a1_2 and a1_2:FindFirstChild("Recoil") then
                            u276 = a1_2:FindFirstChild("Recoil")
                            crewRole = shared.crewRole
                                and require(game.ReplicatedStorage.VehicleModuleScripts.CrewWelds)
                            v2 = crewRole and crewRole.get(a1.chassis, false)

                            if v2 then
                                crewRole.recoil(v2, a1_2, Config.RecoilLength.Value, Value)
                            elseif u276 then
                                task.spawn(function() -- Line: 293; upvalues: u276 (val), Config (val), Value (val)
                                    (game:GetService("TweenService")):Create(
                                        u276,
                                        TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                        {TargetPosition = -Config.RecoilLength.Value}
                                    ):Play()

                                    task.wait(0.05)

                                    ;(game:GetService("TweenService")):Create(
                                        u276,
                                        TweenInfo.new(Value / 200, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                        {TargetPosition = 0}
                                    ):Play()
                                end)
                            end
                        end

                        a1.shakeModule.ShakeCam(Config.GunCaliber.Value, 1)

                        v1 = {}
                        _next = next
                        Children, Children_2 = workspace.Vehicles:GetChildren()

                        for k3, j in _next, Children, Children_2 do
                            if a1.isDifferentTeamOrStudio(j) then
                                table.insert(v1, j)
                            end
                        end

                        v2, _, v3 = a1.aimedObj(Folder)
                        a1.Trajectory.Trajectory(a1.chassis, v8, Folder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1) * (shared.qtune and shared.qtune.shellspeed or 1), Position, Config.GunCaliber.Value, Folder.BulletGravity.Value * workspace.Gravity / 35 * (shared.qtune and shared.qtune.gravity or 1), a1.chassis.HullNode:GetAttribute("SyncVel") or a1.chassis.HullNode.AssemblyLinearVelocity, Folder.Penetration.Value, GunBrick.Orientation, false, Folder, GunBrick, v1, "Roof", v2, v3)
                        game.ReplicatedStorage.ReplicatorGunFX:FireServer(GunBrick, a1_2, Folder.Name, nil, Folder, nil, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)

                        task.defer(function() -- Line: 313; upvalues: a1_2 (val), GunBrick (val), a1 (upval)
                            a1_2:SetAttribute("Ammo", (a1_2:GetAttribute("Ammo")) - 1)
                            task.wait(GunBrick.Parent.Config.ReloadTime.Value)

                            a1.reloadingGuns[a1_2] = nil
                        end)

                        return
                    end
                end

                return
            end

            if a1_2:IsDescendantOf(a1.chassis.Hull) then
                v9 = "Hull"

                if shared.driverMult <= 0 then
                    return
                end
            end

            _, v4 = GunBrick.CFrame:ToObjectSpace(workspace.CurrentCamera.CFrame):ToOrientation()

            if not a1.clipReloading[a1_2]
                and not a1.reloadingGuns[a1_2]
                and a1.overheatGuns[a1_2]
                and not a1.overheatGuns[a1_2][2]
                and not ((a1_2:GetAttribute("Ammo")) <= 0)
                and not ((a1_2:GetAttribute("Health")) <= 0) then
                if 25 < (math.deg((math.abs(v4)))) and not shared.cPressed then
                    return
                end

                if a1.chassis:GetAttribute("Dead") ~= true then
                    v5 = a1.overheatGuns[a1_2][1]

                    if v5 > 360 then
                        v5 = a1.overheatGuns[a1_2]
                        v5[2] = true

                        task.delay(
                            10,
                            function() -- Line: 257; upvalues: a1 (upval), a1_2 (val)
                                local v1 = a1.overheatGuns[a1_2]
                                v1[2] = false
                            end
                        )
                    end

                    Folder = GunBrick.Parent.Config.Shells:FindFirstChildWhichIsA("Folder")
                    Config = a1_2.Config
                    Value_2 = Config.ReloadTime.Value
                    LookVector = GunBrick.CFrame.LookVector
                    Value = Config.GunCaliber.Value
                    a1.reloadingGuns[a1_2] = true
                    v6 = a1.overheatGuns[a1_2]
                    v6[1] = v6[1]
                        + math.clamp(Value, 25, (1 / 0)) ^ 1.5 / 15 * Config.OverheatMult.Value
                    v6 = 2 / Config.Accuracy.Value
                        / ((a1_2:GetAttribute("Health")) / a1_2:GetAttribute("TotalHealth") * 0.8 + 0.2) ^ 2
                    v7 = math.rad((math.random(-v6 * 10000, v6 * 10000)) / 10000)
                    v1 = math.rad((math.random(-180, 180)))
                    v1 = (CFrame.new(Vector3.new(0, 0, 0), LookVector))
                        * CFrame.Angles(0, 0, v1)
                    v8 = v1 * CFrame.Angles(0, v7, 0).LookVector
                    Position = (GunBrick.CFrame * CFrame.new(0, 0, 2)).Position

                    a1.gunFX(Folder, a2)
                    a1.playFireSound(GunBrick)
                    a1.ejectShell(a1.secondaryEjectTbl, Value, Folder, GunBrick)

                    if Folder.Name ~= "ATGM" then
                        task.spawn(function() -- Line: 278; upvalues: Config (val), GunBrick (val), a1 (upval)
                            local v1 = -Config.RecoilForce.Value
                                * GunBrick.CFrame.LookVector
                                / 15
                            local v2 = v1 * (shared.qtune and shared.qtune.recoil or 1)

                            a1.chassis.HullNode:ApplyImpulse(v2)
                            a1.chassis.HullNode:ApplyAngularImpulse(a1.chassis.HullNode.CFrame.RightVector * (v2.Magnitude * 0))
                        end)
                    end

                    if a1_2 and a1_2:FindFirstChild("Recoil") then
                        u276 = a1_2:FindFirstChild("Recoil")
                        crewRole = shared.crewRole
                            and require(game.ReplicatedStorage.VehicleModuleScripts.CrewWelds)
                        v2 = crewRole and crewRole.get(a1.chassis, false)

                        if v2 then
                            crewRole.recoil(v2, a1_2, Config.RecoilLength.Value, Value)
                        elseif u276 then
                            task.spawn(function() -- Line: 293; upvalues: u276 (val), Config (val), Value (val)
                                (game:GetService("TweenService")):Create(
                                    u276,
                                    TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                    {TargetPosition = -Config.RecoilLength.Value}
                                ):Play()

                                task.wait(0.05)

                                ;(game:GetService("TweenService")):Create(
                                    u276,
                                    TweenInfo.new(Value / 200, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                    {TargetPosition = 0}
                                ):Play()
                            end)
                        end
                    end

                    a1.shakeModule.ShakeCam(Config.GunCaliber.Value, 1)

                    v1 = {}
                    _next = next
                    Children, Children_2 = workspace.Vehicles:GetChildren()

                    for k2, i in _next, Children, Children_2 do
                        if a1.isDifferentTeamOrStudio(i) then
                            table.insert(v1, i)
                        end
                    end

                    v2, _, v3 = a1.aimedObj(Folder)
                    a1.Trajectory.Trajectory(a1.chassis, v8, Folder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1) * (shared.qtune and shared.qtune.shellspeed or 1), Position, Config.GunCaliber.Value, Folder.BulletGravity.Value * workspace.Gravity / 35 * (shared.qtune and shared.qtune.gravity or 1), a1.chassis.HullNode:GetAttribute("SyncVel") or a1.chassis.HullNode.AssemblyLinearVelocity, Folder.Penetration.Value, GunBrick.Orientation, false, Folder, GunBrick, v1, v9, v2, v3)
                    game.ReplicatedStorage.ReplicatorGunFX:FireServer(GunBrick, a1_2, Folder.Name, nil, Folder, nil, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)

                    task.defer(function() -- Line: 313; upvalues: a1_2 (val), GunBrick (val), a1 (upval)
                        a1_2:SetAttribute("Ammo", (a1_2:GetAttribute("Ammo")) - 1)
                        task.wait(GunBrick.Parent.Config.ReloadTime.Value)

                        a1.reloadingGuns[a1_2] = nil
                    end)

                    return
                end
            end

            return
        end

        if shared.gunnerMult <= 0 then
            return
        end

        _, v4 = GunBrick.CFrame:ToObjectSpace(workspace.CurrentCamera.CFrame):ToOrientation()

        if not a1.clipReloading[a1_2]
            and not a1.reloadingGuns[a1_2]
            and a1.overheatGuns[a1_2]
            and not a1.overheatGuns[a1_2][2]
            and not ((a1_2:GetAttribute("Ammo")) <= 0)
            and not ((a1_2:GetAttribute("Health")) <= 0) then
            if 25 < (math.deg((math.abs(v4)))) and not shared.cPressed then
                return
            end

            if a1.chassis:GetAttribute("Dead") ~= true then
                v5 = a1.overheatGuns[a1_2][1]

                if v5 > 360 then
                    v5 = a1.overheatGuns[a1_2]
                    v5[2] = true

                    task.delay(
                        10,
                        function() -- Line: 257; upvalues: a1 (upval), a1_2 (val)
                            local v1 = a1.overheatGuns[a1_2]
                            v1[2] = false
                        end
                    )
                end

                Folder = GunBrick.Parent.Config.Shells:FindFirstChildWhichIsA("Folder")
                Config = a1_2.Config
                Value_2 = Config.ReloadTime.Value
                LookVector = GunBrick.CFrame.LookVector
                Value = Config.GunCaliber.Value
                a1.reloadingGuns[a1_2] = true
                v6 = a1.overheatGuns[a1_2]
                v6[1] = v6[1]
                    + math.clamp(Value, 25, (1 / 0)) ^ 1.5 / 15 * Config.OverheatMult.Value
                v6 = 2 / Config.Accuracy.Value
                    / ((a1_2:GetAttribute("Health")) / a1_2:GetAttribute("TotalHealth") * 0.8 + 0.2) ^ 2
                v7 = math.rad((math.random(-v6 * 10000, v6 * 10000)) / 10000)
                v1 = math.rad((math.random(-180, 180)))
                v1 = (CFrame.new(Vector3.new(0, 0, 0), LookVector))
                    * CFrame.Angles(0, 0, v1)
                v8 = v1 * CFrame.Angles(0, v7, 0).LookVector
                Position = (GunBrick.CFrame * CFrame.new(0, 0, 2)).Position

                a1.gunFX(Folder, a2)
                a1.playFireSound(GunBrick)
                a1.ejectShell(a1.secondaryEjectTbl, Value, Folder, GunBrick)

                if Folder.Name ~= "ATGM" then
                    task.spawn(function() -- Line: 278; upvalues: Config (val), GunBrick (val), a1 (upval)
                        local v1 = -Config.RecoilForce.Value * GunBrick.CFrame.LookVector
                            / 15
                        local v2 = v1 * (shared.qtune and shared.qtune.recoil or 1)

                        a1.chassis.HullNode:ApplyImpulse(v2)
                        a1.chassis.HullNode:ApplyAngularImpulse(a1.chassis.HullNode.CFrame.RightVector * (v2.Magnitude * 0))
                    end)
                end

                if a1_2 and a1_2:FindFirstChild("Recoil") then
                    u276 = a1_2:FindFirstChild("Recoil")
                    crewRole = shared.crewRole
                        and require(game.ReplicatedStorage.VehicleModuleScripts.CrewWelds)
                    v2 = crewRole and crewRole.get(a1.chassis, false)

                    if v2 then
                        crewRole.recoil(v2, a1_2, Config.RecoilLength.Value, Value)
                    elseif u276 then
                        task.spawn(function() -- Line: 293; upvalues: u276 (val), Config (val), Value (val)
                            (game:GetService("TweenService")):Create(
                                u276,
                                TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                {TargetPosition = -Config.RecoilLength.Value}
                            ):Play()

                            task.wait(0.05)

                            ;(game:GetService("TweenService")):Create(
                                u276,
                                TweenInfo.new(Value / 200, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {TargetPosition = 0}
                            ):Play()
                        end)
                    end
                end

                a1.shakeModule.ShakeCam(Config.GunCaliber.Value, 1)

                v1 = {}
                _next = next
                Children, Children_2 = workspace.Vehicles:GetChildren()

                for k4, k5 in _next, Children, Children_2 do
                    if a1.isDifferentTeamOrStudio(k5) then
                        table.insert(v1, k5)
                    end
                end

                v2, _, v3 = a1.aimedObj(Folder)
                a1.Trajectory.Trajectory(a1.chassis, v8, Folder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1) * (shared.qtune and shared.qtune.shellspeed or 1), Position, Config.GunCaliber.Value, Folder.BulletGravity.Value * workspace.Gravity / 35 * (shared.qtune and shared.qtune.gravity or 1), a1.chassis.HullNode:GetAttribute("SyncVel") or a1.chassis.HullNode.AssemblyLinearVelocity, Folder.Penetration.Value, GunBrick.Orientation, false, Folder, GunBrick, v1, "Coax", v2, v3)
                game.ReplicatedStorage.ReplicatorGunFX:FireServer(GunBrick, a1_2, Folder.Name, nil, Folder, nil, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)

                task.defer(function() -- Line: 313; upvalues: a1_2 (val), GunBrick (val), a1 (upval)
                    a1_2:SetAttribute("Ammo", (a1_2:GetAttribute("Ammo")) - 1)
                    task.wait(GunBrick.Parent.Config.ReloadTime.Value)

                    a1.reloadingGuns[a1_2] = nil
                end)
            end
        end
    end

    function a1.barrelWillFire(a1) -- Line: 321
        if a1
            and a1:FindFirstChild("AssignedTo")
            and a1.AssignedTo.Value
            and a1.AssignedTo.Value:GetAttribute("Health")
            and (a1.AssignedTo.Value:GetAttribute("Health")) <= 0 then
            return false
        end

        return true
    end

    function a1.accountVolley(a1_2) -- Line: 329; upvalues: a1 (val), u3 (val)
        for k, v in pairs(shared.ammoracktbl) do
            if 0 < (v:GetAttribute("Ammo")) then
                a1.currentammopart = v
                break
            end
        end

        if not a1.currentammopart then
            for k2, i in pairs(shared.ammoracktbl) do
                if i:GetAttribute("Ammo") then
                    a1.currentammopart = i
                    break
                end
            end
        end

        local Attribute_2 = 50 < a1.gunCaliber
            and a1.currentammopart and a1.currentammopart:GetAttribute("ReloadMult")
            or 1
        local v1 = math.clamp((a1.baseReloadTime - 1) / 3, 0, 1)
        local v2 = 1 - (1 - Attribute_2) * v1 / (1 + (a1.gunCaliber - 50) * 0.01)
        a1.ReloadTime = u3 * v2

        if not a1.clip then
            a1.reloading = a1.ReloadTime
        else
            if a1.currentClip <= 0 then
                a1.currentClip = math.min(shared.currentammo, a1.clip)
            end

            a1.currentClip = math.max(a1.currentClip - a1_2, 0)
            a1.clipTextLabel.Text = a1.currentClip .. "/" .. a1.clip
            local clipReload = a1.currentClip <= 0
                and a1.origReloadTime * math.min(shared.currentammo, a1.clip)
                    / a1.clip
                    / a1.reloadMultActual
                    * v2
                or a1.clipReload
            a1.ReloadTime = clipReload
            local clipReload_2 = 0 < a1.currentClip and a1.clipReload or a1.ReloadTime
            a1.reloading = clipReload_2
        end

        if a1.rackDebug then
            v2 = os.clock()

            if a1.lastVolleyClock then
                v1 = v2 - a1.lastVolleyClock
            end

            a1.lastVolleyClock = v2
            local loaderMult = shared.loaderMult
        end
    end

    function a1.fireGun(a1_2, a2, a3) -- Line: 373; upvalues: a1 (val)
        local v1, v2, v3, v4

        if not a1.barrelWillFire(a2) then
            return
        end

        local v5 = a2.Parent.Parent.Config.Shells:WaitForChild(shared.SelectedShell)
        shared.randomRot = math.random(0, 1)

        if shared.randomRot == 0 then
            shared.randomRot = -1
        end

        a1.firstTimeSwitch = false
        local LookVector = a2.CFrame.LookVector
        local v6 = 2 / shared.Accuracy / shared.gunnerMult / shared.multCannon ^ 2
        local v7 = math.rad((math.random(-v6 * 10000, v6 * 10000)) / 10000)
        local v8 = math.rad((math.random(-180, 180)))
        v8 = (CFrame.new(Vector3.new(0, 0, 0), LookVector)) * CFrame.Angles(0, 0, v8)
        local v9 = v8 * CFrame.Angles(0, v7, 0).LookVector
        local Position = a1.gunMount.CFrame:ToWorldSpace((CFrame.new((a2.CFrame:ToObjectSpace(a1.gunMount.CFrame)).Position.X, (a2.CFrame:ToObjectSpace(a1.gunMount.CFrame)).Position.Y, 0))).Position

        a1.gunFX(v5, a3)

        local u111 = (a1.gunCaliber / 30) ^ 1.6 / 8
        task.spawn(function() -- Line: 392; upvalues: u111 (val), a1 (upval)
            if shared.zoomed.Value ~= false then
                (game:GetService("TweenService")):Create(
                    shared.recoilZoom,
                    TweenInfo.new(0.08 * u111, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                    {Value = -u111 / 10}
                ):Play()
            else
                (game:GetService("TweenService")):Create(
                    shared.recoilZoom,
                    TweenInfo.new(0.08 * u111, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                    {Value = u111}
                ):Play()
            end

            a1.shakeModule.ShakeCam(a1.gunCaliber, if shared.SelectedShell ~= "ATGM" then 1 else 0)

            task.delay(
                0.08 * u111,
                function() -- Line: 399; upvalues: u111 (upval)
                    (game:GetService("TweenService")):Create(
                        shared.recoilZoom,
                        TweenInfo.new(u111, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {Value = 0}
                    ):Play()
                end
            )
        end)

        if shared.SelectedShell ~= "ATGM" then
            task.spawn(function() -- Line: 404; upvalues: a1 (upval), Position (val)
                local v1 = -a1.recoilForce * shared.gunMount.CFrame.LookVector / 15

                if shared.crewRole ~= "gunner" then
                    a1.chassis.HullNode:ApplyImpulseAtPosition(v1, Position)
                    return
                end

                local CrewEvent = game.ReplicatedStorage:FindFirstChild("CrewEvent")

                if not CrewEvent then
                    return
                end

                CrewEvent:FireServer("recoil", v1, Position)
            end)
        end

        if a1.gunModel and a1.gunModel:FindFirstChild("Recoil") then
            local Recoil = a1.gunModel:FindFirstChild("Recoil")
            local crewRole = shared.crewRole
                and require(game.ReplicatedStorage.VehicleModuleScripts.CrewWelds)
            local v10 = crewRole and crewRole.get(a1.chassis, false)

            if v10 then
                crewRole.recoil(v10, a1.gunModel, shared.RecoilLength, shared.GunCaliber)
            elseif Recoil then
                task.spawn(function() -- Line: 424; upvalues: Recoil (val)
                    (game:GetService("TweenService")):Create(
                        Recoil,
                        TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {TargetPosition = -shared.RecoilLength}
                    ):Play()

                    task.wait(0.05)

                    ;(game:GetService("TweenService")):Create(
                        Recoil,
                        TweenInfo.new(shared.GunCaliber / 200, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {TargetPosition = 0}
                    ):Play()
                end)
            end
        end

        shared.Penetration = script.Parent.Parent.Shells[shared.SelectedShell].Penetration.Value
        v8 = {}
        local _next = next
        local Children, Children_2 = workspace.Vehicles:GetChildren()

        for k, v in _next, Children, Children_2 do
            if a1.isDifferentTeamOrStudio(v) then
                table.insert(v8, v)
            end
        end

        v4, _, v3 = a1.aimedObj(v5)

        if not a1.shootanims or not next(a1.shootanims) then
            v2, v1 = a2, a1_2
        else
            v2, v1 = a2, a1_2

            for k2, i in pairs(a1.shootanims) do
                if i[2] then
                    for k3, j in pairs(i[2]:GetPlayingAnimationTracks()) do
                        j:Stop()
                    end
                end
            end

            for k4, k5 in pairs(a1.shootanims) do
                k5[1]:Play()
            end
        end

        a1.Trajectory.Trajectory(a1.chassis, v9, v5.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1) * (shared.qtune and shared.qtune.shellspeed or 1), Position, a1.gunCaliber, v5.BulletGravity.Value * workspace.Gravity / 35 * (shared.qtune and shared.qtune.gravity or 1), a1.chassis.HullNode:GetAttribute("SyncVel") or a1.chassis.HullNode.AssemblyLinearVelocity, v5.Penetration.Value, v2.Orientation, false, v5, v2, v8, "Main", v4, v3)
        a1.ejectShell(a1.ejectTbl, a1.gunCaliber, v5)

        v3 = shared.gunMount and a1.backblast(shared.gunMount) or nil
        game.ReplicatedStorage.ReplicatorGunFX:FireServer(v2, a1.chassis.Gun:FindFirstChild(a1.chassis.GunStr.Value), v1, v3, v5, a1.ReloadTime, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)
    end
end

return v1