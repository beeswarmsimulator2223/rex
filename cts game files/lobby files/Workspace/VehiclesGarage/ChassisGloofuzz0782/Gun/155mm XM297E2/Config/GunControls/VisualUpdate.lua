-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Gun["155mm XM297E2"].Config.GunControls.VisualUpdate
-- Decompile time: 34.37 ms

local InputPriority = require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("InputPriority"))
local u15 = {}
local TweenService = game:GetService("TweenService")

local function pitchWorldVertical(a1, a2) -- Line: 6
    local v1 = a1.LookVector:Cross((Vector3.new(0, 1, 0)))

    if not (v1.Magnitude < 0.0001) and not ((math.abs(a2)) < 1e-06) then
        return (CFrame.fromAxisAngle(v1.Unit, a2)) * a1.Rotation + a1.Position
    end

    return a1
end

function u15.init(a1) -- Line: 12; upvalues: u15 (val), TweenService (val), InputPriority (val)
    local chassis = a1.chassis

    if u15.yah then
        pcall(function() -- Line: 16; upvalues: u15 (upval)
            u15.yah:Disconnect()
        end)

        u15.yah = nil
    end

    local function dc() -- Line: 23; upvalues: u15 (upval), a1 (val)
        pcall(function() -- Line: 24; upvalues: u15 (upval)
            u15.yah:Disconnect()
        end)

        u15.yah = nil
        shared.reloadRemaining = nil

        if a1.attachCrosshairTbl then
            for i, v in ipairs(a1.attachCrosshairTbl) do
                if v[1] then
                    pcall(function() -- Line: 34; upvalues: v (val)
                        v[1]:Destroy()
                    end)
                end
            end

            table.clear(a1.attachCrosshairTbl)
        end

        a1.attachCrosshair = nil
        a1.billGui = nil
    end

    if chassis then
        chassis.Destroying:Once(dc)
    end

    u15.yah = a1.runservice.Heartbeat:Connect(function(a1_2)
        -- Line: 45
        -- upvalues: chassis (val), dc (val), a1 (val), TweenService (upval), InputPriority (upval)
        local v1, v2, v3, v4, v5, v6, v7

        if not chassis:IsDescendantOf(workspace)
            or not chassis:FindFirstChild("HullNode")
            or not chassis:FindFirstChild("HullNode") then
            dc()
            return
        end

        local qtune = shared.qtune
        local v8 = qtune
            and (qtune.gravity or 1) * 7 + (qtune.shellspeed or 1) * 13
                + (qtune.ricochet or 1) * 31
            or 0

        if a1._qtBallSig ~= v8 then
            a1._qtBallSig = v8

            if a1.shellchange then
                a1.shellchange()
            end
        end

        local Attribute = chassis:GetAttribute("NoOverheat")
        a1.heatRot = if not Attribute then math.clamp(a1.heatRot - a1_2 * 36, 0, (1 / 0)) else 0
        local _next = next
        local v9 = nil

        for k, v in _next, a1.overheatGuns, v9 do
            v7 = if not Attribute then math.clamp(v[1] - a1_2 * 36, 0, (1 / 0)) else 0
            v[1] = v7

            if Attribute then
                v[2] = false
            end

            v1 = math.clamp(200 - v[1] / 9 * 5, 0, 200)
            v[3].BackgroundColor3 = Color3.fromRGB(200, v1, v1)
            v[4].TextStrokeColor3 = Color3.fromRGB(200, v1, v1)
            v[5].TextStrokeColor3 = Color3.fromRGB(200, v1, v1)

            a1.guiCreatorMS.mgHeat(v[5], v[1])
        end

        if shared.FCS then
            a1.frameCont.Position = UDim2.new(0.5 - shared.xShake * 1 / shared.fovFollow.Value, 0, 0.5 - shared.yShake * 1 / shared.fovFollow.Value, 0)

            if a1.turretModel:GetAttribute("Range") then
                local FCS = a1.frameCont:FindFirstChild("FCS")

                if FCS then
                    if FCS:FindFirstChild("Zoom") then
                        FCS.Zoom.Value.Text = "X"
                            .. math.floor(shared.baseFov * 10 / shared.fov + 0.5) / 10
                    end

                    if FCS:FindFirstChild("Reloaded") then
                        FCS.Reloaded.Value.Text = if not (a1.reloading < 0) then "RELOADING" else "READY"
                    end

                    if FCS:FindFirstChild("ReloadingStatus") then
                        v3 = a1.reloading < 0

                        if a1._fcsReady ~= v3 or a1._fcsStatusGui ~= FCS then
                            v9 = a1
                            a1._fcsReady = v3
                            v9._fcsStatusGui = FCS
                            v4 = TweenService
                            local Green = FCS.ReloadingStatus.Value.Green
                            v6 = TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)
                            v7 = {}
                            local v10 = v3 and Color3.fromRGB(0, 255, 0)
                                or Color3.fromRGB(0, 100, 0)
                            v7.BackgroundColor3 = v10

                            v4:Create(Green, v6, v7):Play()

                            v4 = TweenService
                            local Red = FCS.ReloadingStatus.Value.Red
                            v6 = TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)
                            v7 = {}
                            v10 = v3 and Color3.fromRGB(100, 0, 0) or Color3.fromRGB(255, 0, 0)
                            v7.BackgroundColor3 = v10

                            v4:Create(Red, v6, v7):Play()
                        end
                    end
                end
            end
        elseif chassis and chassis:FindFirstChild("Turret") and chassis.Turret:FindFirstChild("AlignPartVt") then
            local CFrame_2 = chassis.Turret.AlignPartVt.CFrame
            v5 = -shared.offsetFiringAngle
            v6 = CFrame_2.LookVector:Cross((Vector3.new(0, 1, 0)))
            v3 = (if v6.Magnitude < 0.0001 then
                CFrame_2
            else
                if not ((math.abs(v5)) < 1e-06) then
                    (CFrame.fromAxisAngle(v6.Unit, v5)) * CFrame_2.Rotation
                        + CFrame_2.Position
                else
                    CFrame_2)
                * CFrame.new(0, 0, -10900)
            v4 = workspace.CurrentCamera:WorldToScreenPoint(v3.Position)
            a1.frameCont.Position = UDim2.new(-shared.xShake * 1 / shared.fovFollow.Value, v4.X, -shared.yShake * 1 / shared.fovFollow.Value, v4.Y + a1.gs:GetGuiInset().Y)
        end

        a1.distanceBtn.Visible = not (shared.FCS and shared.zoomed.Value
            or not shared.zoomed.Value and 0 < shared.zoomFollow.Value)
            or shared.BToggle

        if shared.zoomed.Value then
            local distanceBtn_2 = a1.distanceBtn
            local Position_2 = a1.frameCont.Position
            v5 = shared.isMobile and UDim2.new(0.07, 0, -0.045, 0)
                or UDim2.new(0.07, 0, 0.03, 0)
            distanceBtn_2.Position = Position_2 + v5
            a1.distanceBtn.TextXAlignment = Enum.TextXAlignment.Left
            a1.distanceBtn.DistanceLabelBtn.TextXAlignment = Enum.TextXAlignment.Left
        else
            if not shared.BToggle then
                a1.distanceBtn.TextXAlignment = Enum.TextXAlignment.Center
                a1.distanceBtn.Position = UDim2.new(0.5, 0, 0.2667, 0)
            else
                a1.distanceBtn.TextXAlignment = Enum.TextXAlignment.Center
                a1.distanceBtn.Position = UDim2.new(0.5, 0, 0.4333, 0)
            end

            a1.distanceBtn.DistanceLabelBtn.TextXAlignment = Enum.TextXAlignment.Center
        end

        local ZoomUIElements = a1.frameCont:FindFirstChild("ZoomUIElements")

        if ZoomUIElements then
            local Zoom_2 = ZoomUIElements:FindFirstChild("Zoom")

            if Zoom_2 then
                Zoom_2.Text = math.floor(shared.baseFov * 10 / shared.fov + 0.5) / 10
                    .. "x"
            end
        end

        if shared.BToggle then
            for k2, i in next, a1.attachCrosshairTbl do
                i[2].Size = UDim2.new(1, 30, 1, 30)
            end
        elseif not shared.zoomed.Value then
            for k3, j in next, a1.attachCrosshairTbl do
                j[2].Size = UDim2.new(1, 30, 1, 30)
            end
        elseif shared.FCS then
            for k4, k5 in next, a1.attachCrosshairTbl do
                k5[2].Size = UDim2.new(1, 30, 1, 30)
            end
        else
            for k6, n in next, a1.attachCrosshairTbl do
                if k6 == 1 then
                    n[2].Size = UDim2.new(0, 0, 0, 0)
                end
            end
        end

        if a1.gravityGun then
            a1.gravityGun.update(a1.mouseDown and not shared.BToggle and not _G.controllingdrone and not chassis:GetAttribute("Dead"))
        end

        if InputPriority.active() or InputPriority.ghost() then
            a1.mouseDown = false
            a1.isSpacePressed = false
            a1.isRKeyPressed = false
        end

        if not chassis:GetAttribute("Dead") then
            if 0 < a1.secondaryCtr and a1.isSpacePressed and not _G.controllingdrone then
                for k7, m in next, a1.secondaryGunBrickTbl do
                    task.spawn(a1.fireSecondary, k7.Parent, m)
                end
            end

            v4 = #a1.secondaryMissileTbl

            if v4 > 0 and a1.isRKeyPressed and not a1.rocketReloading and a1.allowedSpeed then
                a1.rocketReloading = true
                v4 = #a1.secondaryMissileTbl
                v3 = a1.getSecondaryATGMSalvoDelay()

                a1.fireSecondaryATGM("ATGM")

                task.delay(
                    v3,
                    function() -- Line: 149; upvalues: a1 (upval)
                        a1.rocketReloading = false
                    end
                )
            end

            if a1.reloading <= 0 then
                a1.rightGrad.Rotation = 0
                a1.leftGrad.Rotation = 180

                if a1.mouseDown
                    and shared.crewRole ~= "driver"
                    and not a1.gravityGun
                    and not shared.structureToolActive
                    and not shared.BToggle
                    and not _G.controllingdrone
                    and not shared.BToggle
                    and shared.canCannonFire
                    and chassis:GetAttribute("Dead") ~= true
                    and 0 < shared.gunnerMult then
                    local Children, Children_2, _next_7, _shared_3, v11, v12, v13, v14

                    if 0 < shared.currentammo then
                        if not a1.overHeated then
                            v4 = math.random(0, 10000)

                            if not (v4 <= shared.breechMult * 10000) then
                                a1.reloading = 5
                            else
                                if not a1.recoilMount then
                                    a1.playFireSound(a1.gunBrick)
                                else
                                    a1.playFireSound(a1.recoilMount)
                                end

                                a1.playReloadSound(a1.gunMount)

                                v4 = 0

                                for k8 in next, a1.gunBrickTbl do
                                    if a1.barrelWillFire(k8) then
                                        v4 = v4 + 1
                                    end
                                end

                                if v4 > 0 then
                                    if not shared.qinfammo then
                                        _shared_3 = shared
                                        _shared_3.currentammo = math.max(shared.currentammo - v4, 0)
                                    end

                                    a1.accountVolley(v4)

                                    for k9, i5 in next, a1.gunBrickTbl do
                                        a1.fireGun(shared.SelectedShell, k9, i5)
                                    end
                                end

                                a1.ammotextlbl.Text = "Ammo: "
                                    .. shared.currentammo .. "/" .. shared.ammobrought
                                v9 = a1
                                v9.heatRot = v9.heatRot
                                    + math.clamp(a1.gunCaliber, 25, (1 / 0)) ^ 1.5 / 15
                                        * a1.overheatMult

                                if 360 < a1.heatRot then
                                    a1.overHeated = true
                                    task.delay(
                                        10,
                                        function() -- Line: 183; upvalues: a1 (upval)
                                            a1.overHeated = false
                                        end
                                    )
                                end

                                if a1.pendingsel then
                                    _next_7 = next
                                    Children, Children_2 = script.Parent.Parent.Shells:GetChildren()

                                    for k10, i6 in _next_7, Children, Children_2 do
                                        if k10 ~= a1.keyNum then
                                            TweenService:Create(
                                                (shared.barTile(a1.frameBox, (tostring(a1.shellsTable[k10])))).UIStroke,
                                                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                                {Thickness = 0}
                                            ):Play()
                                        else
                                            if a1.selectShell == a1.shellsTable[k10] then
                                                a1.pendingsel = nil
                                                shared.SelectedShell = a1.shellsTable[k10].Name
                                                a1.shellVal.Value = a1.shellsTable[k10].Name
                                                v4 = game.ReplicatedStorage:FindFirstChild("SaveLastShell")

                                                if v4
                                                    and a1.chassis
                                                    and a1.chassis:FindFirstChild("GunStr") then
                                                    v4:FireServer(a1.chassis.GunStr.Value, a1.shellsTable[k10].Name)
                                                end

                                                TweenService:Create(
                                                    shared.barTile(a1.frameBox, (tostring(a1.shellsTable[k10]))),
                                                    TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                                    {BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
                                                ):Play()

                                                for k11, i7 in next, a1.shellsTable do
                                                    if k11 ~= a1.keyNum
                                                        and k11 <= #a1.shellsTable then
                                                        TweenService:Create(
                                                            shared.barTile(a1.frameBox, (tostring(a1.shellsTable[k11]))),
                                                            TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                                            {BackgroundColor3 = Color3.new(0, 0, 0)}
                                                        ):Play()

                                                        v11 = a1
                                                        v12 = a1
                                                        v13, v14 = a1.inputModule.loadSightLines(a1.frameCont, a1.hzFrame, a1.vtFrame, a1.Gui, chassis)
                                                        v11.hzFrame = v13
                                                        v12.vtFrame = v14
                                                    end
                                                end
                                            end

                                            a1.selectShell = a1.shellsTable[k10]
                                            TweenService:Create(
                                                (shared.barTile(a1.frameBox, (tostring(a1.shellsTable[k10])))).UIStroke,
                                                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                                {Thickness = 4}
                                            ):Play()
                                        end
                                    end
                                end
                            end
                        end
                    elseif shared.qinfammo and not a1.overHeated then
                        v4 = math.random(0, 10000)

                        if not (v4 <= shared.breechMult * 10000) then
                            a1.reloading = 5
                        else
                            if not a1.recoilMount then
                                a1.playFireSound(a1.gunBrick)
                            else
                                a1.playFireSound(a1.recoilMount)
                            end

                            a1.playReloadSound(a1.gunMount)

                            v4 = 0

                            for k12 in next, a1.gunBrickTbl do
                                if a1.barrelWillFire(k12) then
                                    v4 = v4 + 1
                                end
                            end

                            if v4 > 0 then
                                if not shared.qinfammo then
                                    _shared_3 = shared
                                    _shared_3.currentammo = math.max(shared.currentammo - v4, 0)
                                end

                                a1.accountVolley(v4)

                                for k13, i8 in next, a1.gunBrickTbl do
                                    a1.fireGun(shared.SelectedShell, k13, i8)
                                end
                            end

                            a1.ammotextlbl.Text = "Ammo: "
                                .. shared.currentammo .. "/" .. shared.ammobrought
                            v9 = a1
                            v9.heatRot = v9.heatRot
                                + math.clamp(a1.gunCaliber, 25, (1 / 0)) ^ 1.5 / 15
                                    * a1.overheatMult

                            if 360 < a1.heatRot then
                                a1.overHeated = true
                                task.delay(
                                    10,
                                    function() -- Line: 183; upvalues: a1 (upval)
                                        a1.overHeated = false
                                    end
                                )
                            end

                            if a1.pendingsel then
                                _next_7 = next
                                Children, Children_2 = script.Parent.Parent.Shells:GetChildren()

                                for k14, i9 in _next_7, Children, Children_2 do
                                    if k14 ~= a1.keyNum then
                                        TweenService:Create(
                                            (shared.barTile(a1.frameBox, (tostring(a1.shellsTable[k14])))).UIStroke,
                                            TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                            {Thickness = 0}
                                        ):Play()
                                    else
                                        if a1.selectShell == a1.shellsTable[k14] then
                                            a1.pendingsel = nil
                                            shared.SelectedShell = a1.shellsTable[k14].Name
                                            a1.shellVal.Value = a1.shellsTable[k14].Name
                                            v4 = game.ReplicatedStorage:FindFirstChild("SaveLastShell")

                                            if v4
                                                and a1.chassis
                                                and a1.chassis:FindFirstChild("GunStr") then
                                                v4:FireServer(a1.chassis.GunStr.Value, a1.shellsTable[k14].Name)
                                            end

                                            TweenService:Create(
                                                shared.barTile(a1.frameBox, (tostring(a1.shellsTable[k14]))),
                                                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                                {BackgroundColor3 = game.ReplicatedStorage:WaitForChild("THEME").Value}
                                            ):Play()

                                            for k15, i10 in next, a1.shellsTable do
                                                if k15 ~= a1.keyNum and k15 <= #a1.shellsTable then
                                                    TweenService:Create(
                                                        shared.barTile(a1.frameBox, (tostring(a1.shellsTable[k15]))),
                                                        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                                        {BackgroundColor3 = Color3.new(0, 0, 0)}
                                                    ):Play()

                                                    v11 = a1
                                                    v12 = a1
                                                    v13, v14 = a1.inputModule.loadSightLines(a1.frameCont, a1.hzFrame, a1.vtFrame, a1.Gui, chassis)
                                                    v11.hzFrame = v13
                                                    v12.vtFrame = v14
                                                end
                                            end
                                        end

                                        a1.selectShell = a1.shellsTable[k14]
                                        TweenService:Create(
                                            (shared.barTile(a1.frameBox, (tostring(a1.shellsTable[k14])))).UIStroke,
                                            TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                                            {Thickness = 4}
                                        ):Play()
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        TweenService:Create(
            a1.heatLeft,
            TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {Rotation = math.clamp(a1.heatRot - a1_2 / 10, 180, 360)}
        ):Play()

        TweenService:Create(
            a1.heatRight,
            TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {Rotation = math.clamp(a1.heatRot - a1_2 / 10, 0, 180)}
        ):Play()

        if not a1.overHeated then
            a1.heatLeft.Parent.ImageTransparency = 1 - 0.7 * a1.heatRot / 360
            a1.heatRight.Parent.ImageTransparency = 1 - 0.7 * a1.heatRot / 360
        else
            a1.heatLeft.Parent.ImageTransparency = 0.3
            a1.heatRight.Parent.ImageTransparency = 0.3
        end

        if 0 < shared.currentammo then
            v4 = a1
            local reloading = v4.reloading
            v6 = a1_2 * shared.loaderMult
            v4.reloading = reloading - v6 * (shared.qtune and shared.qtune.reload or 1)
        end

        local _shared_8 = shared
        v5 = math.max(a1.reloading, 0)
        local loaderMult = shared.loaderMult
        _shared_8.reloadRemaining = v5
            / math.max(loaderMult * (shared.qtune and shared.qtune.reload or 1), 1e-06)
        a1.intVal.Value = math.clamp(360 * (a1.ReloadTime - a1.reloading) / a1.ReloadTime, 0, 360)
        a1.rightGrad.Rotation = math.clamp(360 * (a1.ReloadTime - a1.reloading) / a1.ReloadTime, 0, 180)
        a1.leftGrad.Rotation = math.clamp(360 * (a1.ReloadTime - a1.reloading) / a1.ReloadTime, 180, 360)

        for k16, i11 in next, a1.attachCrosshairTbl do
            _, v2 = a1.segmentRay(i11[3].CFrame.Position, i11[3].CFrame.Position + i11[3].CFrame.LookVector * 5000, false)
            i11[1].WorldPosition = v2
        end
    end)
    table.insert(shared.gunConns, u15.yah)
end

return u15