-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.VisualUpdate
-- Decompile time: 30.79 ms

local InputPriority = require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("InputPriority"))
local u15 = {}

game:GetService("TweenService")

function u15.init(a1) -- Line: 6; upvalues: u15 (val), InputPriority (val)
    local chassis = a1.chassis

    if u15.yah then
        pcall(function() -- Line: 10; upvalues: u15 (upval)
            u15.yah:Disconnect()
        end)

        u15.yah = nil
    end

    local function dc() -- Line: 17; upvalues: u15 (upval)
        pcall(function() -- Line: 18; upvalues: u15 (upval)
            u15.yah:Disconnect()
        end)

        u15.yah = nil
    end

    u15.yah = a1.runservice.Heartbeat:Connect(function(a1_2)
        -- Line: 25
        -- upvalues: chassis (val), u15 (upval), a1 (val), InputPriority (upval)
        if chassis and chassis.Parent and not chassis:GetAttribute("Dead") then
            local v1, v2, v3, v4
            local v5 = a1.camera:ViewportPointToRay(a1.camera.ViewportSize.X / 2, a1.camera.ViewportSize.Y / 2)
            local segmentRay = a1.segmentRay
            local Origin = v5.Origin
            local v6 = v5.Origin + v5.Direction * 5000
            local v7 = {chassis, workspace.VehiclesSim}
            _, v4 = segmentRay(Origin, v6, v7, true)
            local _next = next
            local v8 = nil

            for k, v in _next, a1.MiscCtrlTbl, v8 do
                if not shared.gunBrick then
                    shared.gunBrick = v.Parent
                end

                if not v.Parent:FindFirstChild("AssignedTo")
                    or not v.Parent.AssignedTo.Value
                    or not v.Parent.AssignedTo.Value:GetAttribute("Health") then
                    if not _G.controllingdrone then
                        v.CFrame = CFrame.new(v.Parent.Position, v4)
                    end
                elseif not ((v.Parent.AssignedTo.Value:GetAttribute("Health")) <= 0)
                    and not _G.controllingdrone then
                    v.CFrame = CFrame.new(v.Parent.Position, v4)
                end
            end

            local HzHingeCtrlTbl = a1.HzHingeCtrlTbl or {}
            local VtHingeCtrlTbl = a1.VtHingeCtrlTbl or {}

            if not _G.controllingdrone then
                local mountAlive, v9, v10, v11

                if #HzHingeCtrlTbl > 0 then
                    v9 = chassis:FindFirstChild("HullNode")

                    if v9 then
                        v5 = v9.CFrame:PointToObjectSpace(v4)
                        v10 = math.deg((math.atan2(-v5.X, -v5.Z)))
                        v11 = math.deg((math.atan2(v5.Y, (math.sqrt(v5.X * v5.X + v5.Z * v5.Z)))))

                        function mountAlive(a1) -- Line: 63
                            local Parent = a1.Parent
                            return not (Parent
                                and Parent:FindFirstChild("AssignedTo")
                                    and Parent.AssignedTo.Value
                                        and Parent.AssignedTo.Value:GetAttribute("Health")
                                            and (Parent.AssignedTo.Value:GetAttribute("Health")) <= 0)
                        end

                        for k2, i in next, HzHingeCtrlTbl do
                            if mountAlive(i) then
                                i.TargetAngle = v10
                            end
                        end

                        for k3, j in next, VtHingeCtrlTbl do
                            if mountAlive(j) then
                                j.TargetAngle = -v11
                            end
                        end
                    end
                elseif #VtHingeCtrlTbl > 0 then
                    v9 = chassis:FindFirstChild("HullNode")

                    if v9 then
                        v5 = v9.CFrame:PointToObjectSpace(v4)
                        v10 = math.deg((math.atan2(-v5.X, -v5.Z)))
                        v11 = math.deg((math.atan2(v5.Y, (math.sqrt(v5.X * v5.X + v5.Z * v5.Z)))))

                        function mountAlive(a1) -- Line: 63
                            local Parent = a1.Parent
                            return not (Parent
                                and Parent:FindFirstChild("AssignedTo")
                                    and Parent.AssignedTo.Value
                                        and Parent.AssignedTo.Value:GetAttribute("Health")
                                            and (Parent.AssignedTo.Value:GetAttribute("Health")) <= 0)
                        end

                        for k4, k5 in next, HzHingeCtrlTbl do
                            if mountAlive(k5) then
                                k5.TargetAngle = v10
                            end
                        end

                        for k6, n in next, VtHingeCtrlTbl do
                            if mountAlive(n) then
                                n.TargetAngle = -v11
                            end
                        end
                    end
                end
            end

            if not chassis:IsDescendantOf(workspace)
                or not chassis:FindFirstChild("HullNode")
                or not chassis:FindFirstChild("HullNode") then
                pcall(function() -- Line: 18; upvalues: u15 (upval)
                    u15.yah:Disconnect()
                end)

                u15.yah = nil

                return
            end

            local Attribute = chassis:GetAttribute("NoOverheat")
            a1.heatRot = if not Attribute then
                math.clamp(a1.heatRot - v1 * 36, 0, (1 / 0))
            else
                0
            local _next_4 = next
            v8 = nil

            for k7, m in _next_4, a1.overheatGuns, v8 do
                v2 = if not Attribute then math.clamp(m[1] - v1 * 36, 0, (1 / 0)) else 0
                m[1] = v2

                if Attribute then
                    m[2] = false
                end

                v6 = math.clamp(200 - m[1] / 9 * 5, 0, 200)
                m[3].BackgroundColor3 = Color3.fromRGB(200, v6, v6)
                m[4].TextStrokeColor3 = Color3.fromRGB(200, v6, v6)
                m[5].TextStrokeColor3 = Color3.fromRGB(200, v6, v6)

                a1.guiCreatorMS.mgHeat(m[5], m[1])
            end

            if InputPriority.active() or InputPriority.ghost() then
                a1.mouseDown = false
                a1.isSpacePressed = false
                a1.isRKeyPressed = false
            end

            if not chassis:GetAttribute("Dead") then
                if 0 < a1.secondaryCtr and a1.isSpacePressed and not _G.controllingdrone then
                    for k8, i5 in next, a1.secondaryGunBrickTbl do
                        task.spawn(a1.fireSecondary, k8.Parent, i5)
                    end
                end

                if next(a1.secondaryMissileTbl) ~= nil
                    and a1.isRKeyPressed
                    and not a1.rocketReloading
                    and a1.allowedSpeed then
                    a1.rocketReloading = true
                    v7 = a1.getSecondaryATGMSalvoDelay()

                    a1.fireSecondaryATGM("ATGM")

                    task.delay(
                        v7,
                        function() -- Line: 115; upvalues: a1 (upval)
                            a1.rocketReloading = false
                        end
                    )
                end
            end

            for k9, i6 in next, a1.attachCrosshairTbl do
                _, v3 = a1.segmentRay(
                    i6[3].CFrame.Position,
                    i6[3].CFrame.Position + i6[3].CFrame.LookVector * 500,
                    {chassis},
                    true
                )
                i6[1].WorldPosition = v3
            end

            return
        end

        if u15.yah then
            pcall(function() -- Line: 28; upvalues: u15 (upval)
                u15.yah:Disconnect()

                u15.yah = nil
            end)
        end
    end)

    table.insert(shared.gunConns, u15.yah)
end

return u15