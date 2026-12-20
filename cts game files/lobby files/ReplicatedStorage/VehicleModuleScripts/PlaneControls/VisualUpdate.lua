-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.PlaneControls.VisualUpdate
-- Decompile time: 12.58 ms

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
            _, v3 = a1.segmentRay(
                v5.Origin,
                v5.Origin + v5.Direction * 5000,
                {chassis, workspace.VehiclesSim},
                true
            )
            local _next = next
            local v6 = nil
            local v7 = a1_2

            for k, v in _next, a1.MiscCtrlTbl, v6 do
                if not shared.gunBrick then
                    shared.gunBrick = v.Parent
                end

                if not v.Parent:FindFirstChild("AssignedTo")
                    or not v.Parent.AssignedTo.Value
                    or not v.Parent.AssignedTo.Value:GetAttribute("Health") then
                    if not _G.controllingdrone then
                        v.CFrame = CFrame.new(v.Parent.Position, v3)
                    end
                elseif not ((v.Parent.AssignedTo.Value:GetAttribute("Health")) <= 0)
                    and not _G.controllingdrone then
                    v.CFrame = CFrame.new(v.Parent.Position, v3)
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
                math.clamp(a1.heatRot - v7 * 36, 0, (1 / 0))
            else
                0
            local _next_2 = next
            v6 = nil

            for k2, i in _next_2, a1.overheatGuns, v6 do
                v1 = if not Attribute then math.clamp(i[1] - v7 * 36, 0, (1 / 0)) else 0
                i[1] = v1

                if Attribute then
                    i[2] = false
                end

                v4 = math.clamp(200 - i[1] / 9 * 5, 0, 200)
                i[3].BackgroundColor3 = Color3.fromRGB(200, v4, v4)
                i[4].TextStrokeColor3 = Color3.fromRGB(200, v4, v4)
                i[5].TextStrokeColor3 = Color3.fromRGB(200, v4, v4)

                a1.guiCreatorMS.mgHeat(i[5], i[1])
            end

            if InputPriority.active() or InputPriority.ghost() then
                a1.mouseDown = false
                a1.isSpacePressed = false
                a1.isRKeyPressed = false
            end

            if not chassis:GetAttribute("Dead") then
                if 0 < a1.secondaryCtr and a1.isSpacePressed and not _G.controllingdrone then
                    for k3, j in next, a1.secondaryGunBrickTbl do
                        task.spawn(a1.fireSecondary, k3.Parent, j)
                    end
                end

                local v8 = #a1.secondaryMissileTbl

                if v8 > 0
                    and a1.isRKeyPressed
                    and not a1.rocketReloading
                    and a1.allowedSpeed then
                    a1.rocketReloading = true
                    v8 = #a1.secondaryMissileTbl

                    a1.fireSecondaryATGM("ATGM")

                    task.delay(
                        0.3,
                        function() -- Line: 89; upvalues: a1 (upval)
                            a1.rocketReloading = false
                        end
                    )
                end
            end

            for k4, k5 in next, a1.attachCrosshairTbl do
                _, v2 = a1.segmentRay(
                    k5[3].CFrame.Position,
                    k5[3].CFrame.Position + k5[3].CFrame.LookVector * 500,
                    {chassis},
                    true
                )
                k5[1].WorldPosition = v2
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