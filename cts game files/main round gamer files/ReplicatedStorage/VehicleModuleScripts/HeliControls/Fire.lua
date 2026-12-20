-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.Fire
-- Decompile time: 164.12 ms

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
    local IRLock = require(script:WaitForChild("IRLock"))
    local u11 = nil

    function a1.getSecondaryATGMSalvoDelay() -- Line: 28; upvalues: a1 (val)
        local chassis = a1.chassis and a1.chassis:FindFirstChild("Fuselage")
        return chassis and chassis:GetAttribute("SalvoInterval") or 0.3
    end

    function a1.fireSecondaryATGM(a1_2) -- Line: 33; upvalues: a1 (val), u11 (ref), IRLock (val)
        if _G.controllingdrone then
            return
        end

        if a1.chassis:GetAttribute("Dead") ~= true and not (shared.gunnerMult <= 0) then
            local Children, Children_2, Config, LookVector, Position, _next_2, lockedobj, u143, u161, u472, v1, v2, v3
            local u578 = 0
            local v4 = nil
            local v5 = nil
            local _next = next
            local v6 = nil

            for k, v in _next, a1.secondaryMissileTbl, v6 do
                if u578 == 0
                    and 0 < (tonumber((v:GetAttribute("Ammo"))) or 0)
                    and a1.secondaryMissileTblReload[k] == false then
                    u578 = v:GetAttribute("Order")
                end

                if type(k) == "number" then
                    if not v4 or k < v4 then
                        v4 = k
                    end

                    if not v5 or v5 < k then
                        v5 = k
                    end
                end
            end

            if u578 == 0 then
                return
            end

            local GunBrick = a1.secondaryMissileTbl[u578].GunBrick
            local Folder = GunBrick.Parent.Config.Shells:FindFirstChildWhichIsA("Folder")
            local ATGMType = Folder:FindFirstChild("ATGMType")
                and game.ReplicatedStorage.VehicleModuleScripts.ATGMTypes[Folder.ATGMType.Value]
            local Attribute = ATGMType and ATGMType:GetAttribute("SeekerType")

            if Attribute ~= "ARH" and Attribute ~= "SARH" then
                if not a1.salvo.of(u578)
                    and u578 == v5
                    and 1 < (a1.secondaryMissileTbl[v4]:GetAttribute("MaxAmmo"))
                    and a1.secondaryATGMReloaded == true
                    and a1.secondaryMissileTbl[u578]:GetAttribute("Ammo") ~= 1
                    and not GunBrick:GetAttribute("irlock") then
                    game.ReplicatedStorage.yonkshoo:FireServer()

                    a1.secondaryATGMReloaded = false
                end

                if u11 and u11.gb ~= GunBrick then
                    u11:stop()

                    u11 = nil
                end

                if GunBrick:GetAttribute("irlock")
                    and not GunBrick:GetAttribute("warm")
                    and not GunBrick:GetAttribute("warming") then
                    GunBrick:SetAttribute("warming", true)

                    u143 = IRLock.new(a1, GunBrick)
                    u11 = u143
                    u161 = Folder:FindFirstChild("ATGMType")

                    if u161 then
                        u161 = game.ReplicatedStorage.VehicleModuleScripts.ATGMTypes[Folder.ATGMType.Value]
                    end

                    u143.shellreference = u161
                    u143:beginlock()

                    task.spawn(function() -- Line: 84; upvalues: u161 (val), GunBrick (val), u143 (val), u11 (upval)
                        local v1
                        local v2 = u161:GetAttribute("WarmupTime") or 3
                        local Attribute = u161:GetAttribute("SeekerType")

                        if Attribute ~= "ARH" and Attribute ~= "SARH" then
                            task.wait(v2)

                            if u11 ~= u143 then
                                return
                            end

                            GunBrick:SetAttribute("warm", true)

                            if Attribute == "ARH" or Attribute == "SARH" then
                                v1 = task.spawn(function() -- Line: 112; upvalues: GunBrick (upval), u143 (upval)
                                    while GunBrick:GetAttribute("warm") do
                                        if u143.scanning then
                                            break
                                        end

                                        if shared.isTracking and shared.trackedTarget then
                                            task.wait(0.1)
                                            continue
                                        end

                                        warn("Radar lock lost while armed - canceling")
                                        GunBrick:SetAttribute("warm", false)
                                        u143:stop()

                                        return
                                    end
                                end)
                                table.insert(u143.tasks, v1)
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
                            u143:stop()

                            return
                        end

                        if u11 ~= u143 then
                            return
                        end

                        GunBrick:SetAttribute("warm", true)

                        if Attribute == "ARH" or Attribute == "SARH" then
                            v1 = task.spawn(function() -- Line: 112; upvalues: GunBrick (upval), u143 (upval)
                                while GunBrick:GetAttribute("warm") do
                                    if u143.scanning then
                                        break
                                    end

                                    if shared.isTracking and shared.trackedTarget then
                                        task.wait(0.1)
                                        continue
                                    end

                                    warn("Radar lock lost while armed - canceling")
                                    GunBrick:SetAttribute("warm", false)
                                    u143:stop()

                                    return
                                end
                            end)
                            table.insert(u143.tasks, v1)
                        end
                    end)
                end

                if GunBrick:GetAttribute("irlock") and not GunBrick:GetAttribute("warm") then
                    return
                end

                if not GunBrick:GetAttribute("irlock") then
                    Config = GunBrick.Parent.Config
                    shared.randomRot = math.random(0, 1)

                    if shared.randomRot == 0 then
                        shared.randomRot = -1
                    end

                    LookVector = GunBrick.CFrame.LookVector
                    Position = GunBrick.Parent.CFrame.Position

                    a1.playFireSound(GunBrick)
                    a1.shakeModule.ShakeCam(Config.GunCaliber.Value, 0)

                    v2 = a1.ShakeCalculator.calculateShakeGunFX(Config.GunCaliber.Value, GunBrick.Position)
                    a1.FreeCamShake:Fire(v2.intensity, v2.roughness, v2.fadeIn, v2.fadeOut)

                    v2 = {}
                    _next_2 = next
                    Children, Children_2 = workspace.Vehicles:GetChildren()

                    for k3, j in _next_2, Children, Children_2 do
                        if a1.isDifferentTeamOrStudio(j) then
                            table.insert(v2, j)
                        end
                    end

                    lockedobj, _, v3 = a1.aimedObj(Folder)

                    if u11 and GunBrick:GetAttribute("irlock") and u11.lockedobj then
                        lockedobj = u11.lockedobj
                        lockedobj:SetAttribute("irlocked", true)

                        v3 = lockedobj.CFrame:ToObjectSpace((CFrame.new(u11.bestpos)))
                        u11:stop()

                        u11.lockedobj = nil

                        if not a1.salvo.of(u578)
                            and u578 == v5
                            and 1 < (a1.secondaryMissileTbl[v4]:GetAttribute("MaxAmmo"))
                            and a1.secondaryATGMReloaded == true
                            and a1.secondaryMissileTbl[u578]:GetAttribute("Ammo") ~= 1 then
                            game.ReplicatedStorage.yonkshoo:FireServer()

                            a1.secondaryATGMReloaded = false
                        end
                    end

                    GunBrick:SetAttribute("warming", false)
                    GunBrick:SetAttribute("warm", false)
                    a1.ejectShell(a1.secondaryEjectTbl, Config.GunCaliber.Value, Folder, GunBrick)
                    a1.Trajectory.Trajectory(a1.chassis, LookVector, Folder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1), Position, Config.GunCaliber.Value, Folder.BulletGravity.Value * workspace.Gravity / 35, a1.chassis.HullNode.AssemblyLinearVelocity, Folder.Penetration.Value, GunBrick.Orientation, false, Folder, GunBrick, v2, "Missile", lockedobj, v3, u11)
                    game.ReplicatedStorage.ReplicatorGunFX:FireServer(GunBrick, "Helicopter", v1, a1.backblast(a1.secondaryMissileTbl[u578]), Folder, nil, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)

                    a1.secondaryMissileTblReload[u578] = true

                    if a1.salvo.spent(u578, true) then
                        return
                    end

                    u472 = a1.secondaryMissileTbl[u578]
                    task.delay(
                        (tonumber((u472:GetAttribute("ReplenishTime"))) or 10) + (tonumber(a1.reloadTime) or 10),
                        function() -- Line: 184; upvalues: a1 (upval), u578 (ref), u472 (val)
                            if a1.secondaryMissileTbl[u578] == u472 then
                                a1.secondaryMissileTblReload[u578] = false
                            end
                        end
                    )

                    return
                end

                if u11 and u11.lockedobj then
                    Config = GunBrick.Parent.Config
                    shared.randomRot = math.random(0, 1)

                    if shared.randomRot == 0 then
                        shared.randomRot = -1
                    end

                    LookVector = GunBrick.CFrame.LookVector
                    Position = GunBrick.Parent.CFrame.Position

                    a1.playFireSound(GunBrick)
                    a1.shakeModule.ShakeCam(Config.GunCaliber.Value, 0)

                    v2 = a1.ShakeCalculator.calculateShakeGunFX(Config.GunCaliber.Value, GunBrick.Position)
                    a1.FreeCamShake:Fire(v2.intensity, v2.roughness, v2.fadeIn, v2.fadeOut)

                    v2 = {}
                    _next_2 = next
                    Children, Children_2 = workspace.Vehicles:GetChildren()

                    for k2, i in _next_2, Children, Children_2 do
                        if a1.isDifferentTeamOrStudio(i) then
                            table.insert(v2, i)
                        end
                    end

                    lockedobj, _, v3 = a1.aimedObj(Folder)

                    if u11 and GunBrick:GetAttribute("irlock") and u11.lockedobj then
                        lockedobj = u11.lockedobj
                        lockedobj:SetAttribute("irlocked", true)

                        v3 = lockedobj.CFrame:ToObjectSpace((CFrame.new(u11.bestpos)))
                        u11:stop()

                        u11.lockedobj = nil

                        if not a1.salvo.of(u578)
                            and u578 == v5
                            and 1 < (a1.secondaryMissileTbl[v4]:GetAttribute("MaxAmmo"))
                            and a1.secondaryATGMReloaded == true
                            and a1.secondaryMissileTbl[u578]:GetAttribute("Ammo") ~= 1 then
                            game.ReplicatedStorage.yonkshoo:FireServer()

                            a1.secondaryATGMReloaded = false
                        end
                    end

                    GunBrick:SetAttribute("warming", false)
                    GunBrick:SetAttribute("warm", false)
                    a1.ejectShell(a1.secondaryEjectTbl, Config.GunCaliber.Value, Folder, GunBrick)
                    a1.Trajectory.Trajectory(a1.chassis, LookVector, Folder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1), Position, Config.GunCaliber.Value, Folder.BulletGravity.Value * workspace.Gravity / 35, a1.chassis.HullNode.AssemblyLinearVelocity, Folder.Penetration.Value, GunBrick.Orientation, false, Folder, GunBrick, v2, "Missile", lockedobj, v3, u11)
                    game.ReplicatedStorage.ReplicatorGunFX:FireServer(GunBrick, "Helicopter", v1, a1.backblast(a1.secondaryMissileTbl[u578]), Folder, nil, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)

                    a1.secondaryMissileTblReload[u578] = true

                    if a1.salvo.spent(u578, true) then
                        return
                    end

                    u472 = a1.secondaryMissileTbl[u578]
                    task.delay(
                        (tonumber((u472:GetAttribute("ReplenishTime"))) or 10) + (tonumber(a1.reloadTime) or 10),
                        function() -- Line: 184; upvalues: a1 (upval), u578 (ref), u472 (val)
                            if a1.secondaryMissileTbl[u578] == u472 then
                                a1.secondaryMissileTblReload[u578] = false
                            end
                        end
                    )

                    return
                end

                return
            end

            if shared.isTracking and shared.trackedTarget then
                if not a1.salvo.of(u578)
                    and u578 == v5
                    and 1 < (a1.secondaryMissileTbl[v4]:GetAttribute("MaxAmmo"))
                    and a1.secondaryATGMReloaded == true
                    and a1.secondaryMissileTbl[u578]:GetAttribute("Ammo") ~= 1
                    and not GunBrick:GetAttribute("irlock") then
                    game.ReplicatedStorage.yonkshoo:FireServer()

                    a1.secondaryATGMReloaded = false
                end

                if u11 and u11.gb ~= GunBrick then
                    u11:stop()

                    u11 = nil
                end

                if GunBrick:GetAttribute("irlock")
                    and not GunBrick:GetAttribute("warm")
                    and not GunBrick:GetAttribute("warming") then
                    GunBrick:SetAttribute("warming", true)

                    u143 = IRLock.new(a1, GunBrick)
                    u11 = u143
                    u161 = Folder:FindFirstChild("ATGMType")

                    if u161 then
                        u161 = game.ReplicatedStorage.VehicleModuleScripts.ATGMTypes[Folder.ATGMType.Value]
                    end

                    u143.shellreference = u161
                    u143:beginlock()

                    task.spawn(function() -- Line: 84; upvalues: u161 (val), GunBrick (val), u143 (val), u11 (upval)
                        local v1
                        local v2 = u161:GetAttribute("WarmupTime") or 3
                        local Attribute = u161:GetAttribute("SeekerType")

                        if Attribute ~= "ARH" and Attribute ~= "SARH" then
                            task.wait(v2)

                            if u11 ~= u143 then
                                return
                            end

                            GunBrick:SetAttribute("warm", true)

                            if Attribute == "ARH" or Attribute == "SARH" then
                                v1 = task.spawn(function() -- Line: 112; upvalues: GunBrick (upval), u143 (upval)
                                    while GunBrick:GetAttribute("warm") do
                                        if u143.scanning then
                                            break
                                        end

                                        if shared.isTracking and shared.trackedTarget then
                                            task.wait(0.1)
                                            continue
                                        end

                                        warn("Radar lock lost while armed - canceling")
                                        GunBrick:SetAttribute("warm", false)
                                        u143:stop()

                                        return
                                    end
                                end)
                                table.insert(u143.tasks, v1)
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
                            u143:stop()

                            return
                        end

                        if u11 ~= u143 then
                            return
                        end

                        GunBrick:SetAttribute("warm", true)

                        if Attribute == "ARH" or Attribute == "SARH" then
                            v1 = task.spawn(function() -- Line: 112; upvalues: GunBrick (upval), u143 (upval)
                                while GunBrick:GetAttribute("warm") do
                                    if u143.scanning then
                                        break
                                    end

                                    if shared.isTracking and shared.trackedTarget then
                                        task.wait(0.1)
                                        continue
                                    end

                                    warn("Radar lock lost while armed - canceling")
                                    GunBrick:SetAttribute("warm", false)
                                    u143:stop()

                                    return
                                end
                            end)
                            table.insert(u143.tasks, v1)
                        end
                    end)
                end

                if GunBrick:GetAttribute("irlock") and not GunBrick:GetAttribute("warm") then
                    return
                end

                if not GunBrick:GetAttribute("irlock") then
                    Config = GunBrick.Parent.Config
                    shared.randomRot = math.random(0, 1)

                    if shared.randomRot == 0 then
                        shared.randomRot = -1
                    end

                    LookVector = GunBrick.CFrame.LookVector
                    Position = GunBrick.Parent.CFrame.Position

                    a1.playFireSound(GunBrick)
                    a1.shakeModule.ShakeCam(Config.GunCaliber.Value, 0)

                    v2 = a1.ShakeCalculator.calculateShakeGunFX(Config.GunCaliber.Value, GunBrick.Position)
                    a1.FreeCamShake:Fire(v2.intensity, v2.roughness, v2.fadeIn, v2.fadeOut)

                    v2 = {}
                    _next_2 = next
                    Children, Children_2 = workspace.Vehicles:GetChildren()

                    for k6, n in _next_2, Children, Children_2 do
                        if a1.isDifferentTeamOrStudio(n) then
                            table.insert(v2, n)
                        end
                    end

                    lockedobj, _, v3 = a1.aimedObj(Folder)

                    if u11 and GunBrick:GetAttribute("irlock") and u11.lockedobj then
                        lockedobj = u11.lockedobj
                        lockedobj:SetAttribute("irlocked", true)

                        v3 = lockedobj.CFrame:ToObjectSpace((CFrame.new(u11.bestpos)))
                        u11:stop()

                        u11.lockedobj = nil

                        if not a1.salvo.of(u578)
                            and u578 == v5
                            and 1 < (a1.secondaryMissileTbl[v4]:GetAttribute("MaxAmmo"))
                            and a1.secondaryATGMReloaded == true
                            and a1.secondaryMissileTbl[u578]:GetAttribute("Ammo") ~= 1 then
                            game.ReplicatedStorage.yonkshoo:FireServer()

                            a1.secondaryATGMReloaded = false
                        end
                    end

                    GunBrick:SetAttribute("warming", false)
                    GunBrick:SetAttribute("warm", false)
                    a1.ejectShell(a1.secondaryEjectTbl, Config.GunCaliber.Value, Folder, GunBrick)
                    a1.Trajectory.Trajectory(a1.chassis, LookVector, Folder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1), Position, Config.GunCaliber.Value, Folder.BulletGravity.Value * workspace.Gravity / 35, a1.chassis.HullNode.AssemblyLinearVelocity, Folder.Penetration.Value, GunBrick.Orientation, false, Folder, GunBrick, v2, "Missile", lockedobj, v3, u11)
                    game.ReplicatedStorage.ReplicatorGunFX:FireServer(GunBrick, "Helicopter", v1, a1.backblast(a1.secondaryMissileTbl[u578]), Folder, nil, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)

                    a1.secondaryMissileTblReload[u578] = true

                    if a1.salvo.spent(u578, true) then
                        return
                    end

                    u472 = a1.secondaryMissileTbl[u578]
                    task.delay(
                        (tonumber((u472:GetAttribute("ReplenishTime"))) or 10) + (tonumber(a1.reloadTime) or 10),
                        function() -- Line: 184; upvalues: a1 (upval), u578 (ref), u472 (val)
                            if a1.secondaryMissileTbl[u578] == u472 then
                                a1.secondaryMissileTblReload[u578] = false
                            end
                        end
                    )

                    return
                end

                if u11 and u11.lockedobj then
                    Config = GunBrick.Parent.Config
                    shared.randomRot = math.random(0, 1)

                    if shared.randomRot == 0 then
                        shared.randomRot = -1
                    end

                    LookVector = GunBrick.CFrame.LookVector
                    Position = GunBrick.Parent.CFrame.Position

                    a1.playFireSound(GunBrick)
                    a1.shakeModule.ShakeCam(Config.GunCaliber.Value, 0)

                    v2 = a1.ShakeCalculator.calculateShakeGunFX(Config.GunCaliber.Value, GunBrick.Position)
                    a1.FreeCamShake:Fire(v2.intensity, v2.roughness, v2.fadeIn, v2.fadeOut)

                    v2 = {}
                    _next_2 = next
                    Children, Children_2 = workspace.Vehicles:GetChildren()

                    for k4, k5 in _next_2, Children, Children_2 do
                        if a1.isDifferentTeamOrStudio(k5) then
                            table.insert(v2, k5)
                        end
                    end

                    lockedobj, _, v3 = a1.aimedObj(Folder)

                    if u11 and GunBrick:GetAttribute("irlock") and u11.lockedobj then
                        lockedobj = u11.lockedobj
                        lockedobj:SetAttribute("irlocked", true)

                        v3 = lockedobj.CFrame:ToObjectSpace((CFrame.new(u11.bestpos)))
                        u11:stop()

                        u11.lockedobj = nil

                        if not a1.salvo.of(u578)
                            and u578 == v5
                            and 1 < (a1.secondaryMissileTbl[v4]:GetAttribute("MaxAmmo"))
                            and a1.secondaryATGMReloaded == true
                            and a1.secondaryMissileTbl[u578]:GetAttribute("Ammo") ~= 1 then
                            game.ReplicatedStorage.yonkshoo:FireServer()

                            a1.secondaryATGMReloaded = false
                        end
                    end

                    GunBrick:SetAttribute("warming", false)
                    GunBrick:SetAttribute("warm", false)
                    a1.ejectShell(a1.secondaryEjectTbl, Config.GunCaliber.Value, Folder, GunBrick)
                    a1.Trajectory.Trajectory(a1.chassis, LookVector, Folder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1), Position, Config.GunCaliber.Value, Folder.BulletGravity.Value * workspace.Gravity / 35, a1.chassis.HullNode.AssemblyLinearVelocity, Folder.Penetration.Value, GunBrick.Orientation, false, Folder, GunBrick, v2, "Missile", lockedobj, v3, u11)
                    game.ReplicatedStorage.ReplicatorGunFX:FireServer(GunBrick, "Helicopter", v1, a1.backblast(a1.secondaryMissileTbl[u578]), Folder, nil, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)

                    a1.secondaryMissileTblReload[u578] = true

                    if a1.salvo.spent(u578, true) then
                        return
                    end

                    u472 = a1.secondaryMissileTbl[u578]
                    task.delay(
                        (tonumber((u472:GetAttribute("ReplenishTime"))) or 10) + (tonumber(a1.reloadTime) or 10),
                        function() -- Line: 184; upvalues: a1 (upval), u578 (ref), u472 (val)
                            if a1.secondaryMissileTbl[u578] == u472 then
                                a1.secondaryMissileTblReload[u578] = false
                            end
                        end
                    )

                    return
                end

                return
            end

            warn("Cannot fire " .. Attribute .. " missile: No radar lock detected")
        end
    end

    function a1.fireSecondary(a1_2, a2) -- Line: 191; upvalues: a1 (val)
        local v1
        local GunBrick = a1_2.GunBrick
        _, v1 = GunBrick.CFrame:ToObjectSpace(workspace.CurrentCamera.CFrame):ToOrientation()

        if not a1.clipReloading[a1_2]
            and not a1.reloadingGuns[a1_2]
            and not a1.overheatGuns[a1_2][2]
            and not ((a1_2:GetAttribute("Ammo")) <= 0)
            and not ((a1_2:GetAttribute("Health")) <= 0) then
            if 25 < (math.deg((math.abs(v1)))) and not shared.cPressed then
                return
            end

            if a1.chassis:GetAttribute("Dead") ~= true then
                local v2, v3
                local v4 = a1.overheatGuns[a1_2][1]

                if v4 > 360 then
                    v4 = a1.overheatGuns[a1_2]
                    v4[2] = true

                    task.delay(
                        10,
                        function() -- Line: 203; upvalues: a1 (upval), a1_2 (val)
                            local v1 = a1.overheatGuns[a1_2]
                            v1[2] = false
                        end
                    )
                end

                local Folder = GunBrick.Parent.Config.Shells:FindFirstChildWhichIsA("Folder")
                local Config = a1_2.Config
                local Value_2 = Config.ReloadTime.Value
                local LookVector = GunBrick.CFrame.LookVector
                local Value = Config.GunCaliber.Value
                a1.reloadingGuns[a1_2] = true
                local v5 = a1.overheatGuns[a1_2]
                v5[1] = v5[1]
                    + math.clamp(Value, 25, (1 / 0)) ^ 1.5 / 15 * Config.OverheatMult.Value
                v5 = 2 / Config.Accuracy.Value
                    / ((a1_2:GetAttribute("Health")) / a1_2:GetAttribute("TotalHealth") * 0.8 + 0.2) ^ 2
                local v6 = math.rad((math.random(-v5 * 10000, v5 * 10000)) / 10000)
                local v7 = math.rad((math.random(-180, 180)))
                v7 = (CFrame.new(Vector3.new(0, 0, 0), LookVector))
                    * CFrame.Angles(0, 0, v7)
                v4 = v7 * CFrame.Angles(0, v6, 0).LookVector
                local Position = (GunBrick.CFrame * CFrame.new(0, 0, 2)).Position

                a1.gunFX(Folder, a2, GunBrick)
                a1.playFireSound(GunBrick)
                a1.ejectShell(a1.secondaryEjectTbl, Value, Folder, GunBrick)

                if Folder.Name ~= "ATGM" then
                    task.spawn(function()
                        -- Line: 224
                        -- upvalues: a1 (upval), Config (val), GunBrick (val), Position (val)
                        a1.chassis.HullNode:ApplyImpulseAtPosition(-Config.RecoilForce.Value * GunBrick.CFrame.LookVector / 15, Position)
                    end)
                end

                if a1_2 and a1_2:FindFirstChild("Recoil") then
                    local u188 = a1_2:FindFirstChild("Recoil")

                    if u188 then
                        task.spawn(function() -- Line: 231; upvalues: u188 (val), Config (val), Value (val)
                            (game:GetService("TweenService")):Create(
                                u188,
                                TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                                {TargetPosition = -Config.RecoilLength.Value}
                            ):Play()

                            task.wait(0.05)

                            ;(game:GetService("TweenService")):Create(
                                u188,
                                TweenInfo.new(Value / 200, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                {TargetPosition = 0}
                            ):Play()
                        end)
                    end
                end

                a1.shakeModule.ShakeCam(Config.GunCaliber.Value, 1)

                v7 = {}
                local _next = next
                local Children, Children_2 = workspace.Vehicles:GetChildren()

                for k, v in _next, Children, Children_2 do
                    if a1.isDifferentTeamOrStudio(v) then
                        table.insert(v7, v)
                    end
                end

                v2, _, v3 = a1.aimedObj(Folder)
                a1.Trajectory.Trajectory(a1.chassis, v4, Folder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1), Position, Config.GunCaliber.Value, Folder.BulletGravity.Value * workspace.Gravity / 35, a1.chassis.HullNode.AssemblyLinearVelocity, Folder.Penetration.Value, GunBrick.Orientation, false, Folder, GunBrick, v7, "Hull", v2, v3)
                game.ReplicatedStorage.ReplicatorGunFX:FireServer(GunBrick, a1_2, Folder.Name, nil, Folder, nil, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)

                task.defer(function() -- Line: 251; upvalues: a1_2 (val), GunBrick (val), a1 (upval)
                    a1_2:SetAttribute("Ammo", (a1_2:GetAttribute("Ammo")) - 1)
                    task.wait(GunBrick.Parent.Config.ReloadTime.Value)

                    a1.reloadingGuns[a1_2] = nil
                end)
            end
        end
    end

    function a1.fireGun(a1_2, a2, a3) -- Line: 259; upvalues: a1 (val), u3 (val)
        local v1, v2, v3, v4, v5
        local v6 = script.Parent.Parent.Shells[shared.SelectedShell]
        shared.randomRot = math.random(0, 1)

        if shared.randomRot == 0 then
            shared.randomRot = -1
        end

        a1.firstTimeSwitch = false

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

        local v7 = 1
            - (1 - (50 < a1.gunCaliber and a1.currentammopart:GetAttribute("ReloadMult") or 1))
                / (1 + (a1.gunCaliber - 50) * 0.01)
        a1.ReloadTime = u3 * v7

        if not a1.clip then
            a1.reloading = a1.ReloadTime
        else
            v4 = a1
            v4.currentClip = v4.currentClip - 1
            a1.clipTextLabel.Text = a1.currentClip .. "/" .. a1.clip
            v4 = a1
            local clipReload = a1.currentClip <= 0
                and a1.origReloadTime * math.min(shared.currentammo, a1.clip)
                    / a1.clip
                    / a1.reloadMultActual
                    * v7
                or a1.clipReload
            v4.ReloadTime = clipReload
            v4 = a1
            local clipReload_2 = 0 < a1.currentClip and a1.clipReload or a1.ReloadTime
            v4.reloading = clipReload_2

            if a1.currentClip == 0 then
                a1.currentClip = math.min(shared.currentammo, a1.clip)
            end
        end

        local LookVector = a2.CFrame.LookVector
        local v8 = 2 / shared.Accuracy / shared.gunnerMult / shared.multCannon ^ 2
        v4 = math.rad((math.random(-v8 * 10000, v8 * 10000)) / 10000)
        local v9 = math.rad((math.random(-180, 180)))
        v9 = (CFrame.new(Vector3.new(0, 0, 0), LookVector)) * CFrame.Angles(0, 0, v9)
        v7 = v9 * CFrame.Angles(0, v4, 0).LookVector
        local Position = a1.gunMount.CFrame:ToWorldSpace((CFrame.new((a2.CFrame:ToObjectSpace(a1.gunMount.CFrame)).Position.X, (a2.CFrame:ToObjectSpace(a1.gunMount.CFrame)).Position.Y, 0))).Position

        a1.gunFX(v6, a3)

        local u261 = (a1.gunCaliber / 30) ^ 1.6 / 8
        task.spawn(function() -- Line: 304; upvalues: u261 (val), a1 (upval)
            if shared.zoomed.Value ~= false then
                (game:GetService("TweenService")):Create(
                    shared.recoilZoom,
                    TweenInfo.new(0.08 * u261, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                    {Value = -u261 / 10}
                ):Play()
            else
                (game:GetService("TweenService")):Create(
                    shared.recoilZoom,
                    TweenInfo.new(0.08 * u261, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                    {Value = u261}
                ):Play()
            end

            a1.shakeModule.ShakeCam(a1.gunCaliber, if shared.SelectedShell ~= "ATGM" then 1 else 0)

            task.delay(
                0.08 * u261,
                function() -- Line: 311; upvalues: u261 (upval)
                    (game:GetService("TweenService")):Create(
                        shared.recoilZoom,
                        TweenInfo.new(u261, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {Value = 0}
                    ):Play()
                end
            )
        end)

        if shared.SelectedShell ~= "ATGM" then
            task.spawn(function() -- Line: 316; upvalues: a1 (upval), Position (val)
                a1.chassis.HullNode:ApplyImpulseAtPosition(-a1.recoilForce * shared.gunMount.CFrame.LookVector / 15, Position)
            end)
        end

        if a1.gunModel and a1.gunModel:FindFirstChild("Recoil") then
            local Recoil = a1.gunModel:FindFirstChild("Recoil")

            if Recoil then
                task.spawn(function() -- Line: 324; upvalues: Recoil (val)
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
        v9 = {}
        local _next = next
        local Children, Children_2 = workspace.Vehicles:GetChildren()

        for k3, j in _next, Children, Children_2 do
            if a1.isDifferentTeamOrStudio(j) then
                table.insert(v9, j)
            end
        end

        v5, _, v3 = a1.aimedObj(v6)

        if not a1.shootanims or not next(a1.shootanims) then
            v2, v1 = a2, a1_2
        else
            v2, v1 = a2, a1_2

            for k4, k5 in pairs(a1.shootanims) do
                if k5[2] then
                    for k6, n in pairs(k5[2]:GetPlayingAnimationTracks()) do
                        n:Stop()
                    end
                end
            end

            for k7, m in pairs(a1.shootanims) do
                m[1]:Play()
            end
        end

        a1.Trajectory.Trajectory(a1.chassis, v7, v6.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1), Position, a1.gunCaliber, v6.BulletGravity.Value * workspace.Gravity / 35, a1.chassis.HullNode.AssemblyLinearVelocity, v6.Penetration.Value, v2.Orientation, false, v6, v2, v9, "Main", v5, v3)
        a1.ejectShell(a1.ejectTbl, a1.gunCaliber, v6)

        v3 = shared.gunMount and a1.backblast(shared.gunMount) or nil
        game.ReplicatedStorage.ReplicatorGunFX:FireServer(v2, a1.chassis.Gun:FindFirstChild(a1.chassis.GunStr.Value), v1, v3, v6, a1.ReloadTime, shared.qtune and shared.qtune.pitch or 1, shared.qtune and shared.qtune.volume or 1, shared.qfiresound)
    end
end

return v1