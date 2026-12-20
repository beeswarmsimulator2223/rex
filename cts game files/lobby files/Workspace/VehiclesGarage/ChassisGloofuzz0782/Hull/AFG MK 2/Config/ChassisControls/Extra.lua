-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Hull["AFG MK 2"].Config.ChassisControls.Extra
-- Decompile time: 4.58 ms

return {
    init = function(a1) -- Line: 3
        function a1.bailOut() -- Line: 4; upvalues: a1 (val)
            if a1.chassis:GetAttribute("Dead") ~= true then
                if shared.fkeyhb then
                    shared.fkeyhb:Disconnect()
                end

                if shared.fkeyhb2 then
                    shared.fkeyhb2:Disconnect()
                end

                if shared.jkeyhb then
                    shared.jkeyhb:Disconnect()
                end

                game.ReplicatedStorage.Bail:FireServer()
            end
        end

        local v1 = a1.runService.RenderStepped:Connect(function(a1_2) -- Line: 13; upvalues: a1 (val)
            a1.frameRate = a1.frameRateSmoothing * a1.frameRate
                + (1 - a1.frameRateSmoothing) * (1 / a1_2)

            if a1.chassis
                and a1.chassis.PrimaryPart
                and a1.chassis.PrimaryPart.Position.Y <= -375
                and not a1.processedforcebailevent then
                a1.processedforcebailevent = true
                a1.chassis.PrimaryPart.Anchored = true
                local crewtbl = require(game.ReplicatedStorage:WaitForChild("crewtbl"))
                local v1 = {}

                for k, v in pairs(a1.chassis:GetDescendants()) do
                    if v:IsA("BasePart") then
                        v.Anchored = true
                    end

                    if v:IsA("BasePart")
                        and v:GetAttribute("Health")
                        and table.find(crewtbl, v.Name) then
                        table.insert(v1, v)
                    end
                end

                a1.bailOut(v1)
            end
        end)

        table.insert(shared.chassisConns, v1)
    end,
}