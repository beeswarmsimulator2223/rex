-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliControls.Extra
-- Decompile time: 5.29 ms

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

        local v1 = a1.runservice.RenderStepped:Connect(function(a1_2) -- Line: 13; upvalues: a1 (val)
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

        v1 = game.ReplicatedStorage.Resupply.OnClientEvent:Connect(function(a1_2, a2, a3)
            -- Line: 42
            -- upvalues: a1 (val)
            if a1_2 ~= 1 and a1_2 == 2 and a3 then
                local _shared = shared
                _shared.currentammo = math.min(shared.currentammo + (a3 or 0), shared.ammobrought)
                shared.ui3.ammoTextLbl.Text = "Ammo: "
                    .. shared.currentammo .. "/" .. shared.ammobrought
            end

            if shared.barTile(a1.frameBox, "Smoke") and a1_2 ~= 4 and a1_2 ~= 5 then end

            if shared.barTile(a1.frameBox, "RKT") then
                local TweenService = game:GetService("TweenService")

                if a1_2 == 10 then
                    TweenService:Create(
                        (shared.barTile(a1.frameBox, "RKT")).LoadingBar,
                        TweenInfo.new(a2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {Size = UDim2.new(1, 0, 1, 0)}
                    ):Play()
                elseif a1_2 == 11 then
                    TweenService:Create(
                        (shared.barTile(a1.frameBox, "RKT")).LoadingBar,
                        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Size = UDim2.new(1, 0, 0, 0)}
                    ):Play()

                    task.wait(0.3)

                    TweenService:Create(
                        (shared.barTile(a1.frameBox, "RKT")).LoadingBar,
                        TweenInfo.new(math.clamp((a2 or 0.3) - 0.3, 0, 99999), Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                        {Size = UDim2.new(1, 0, 1, 0)}
                    ):Play()
                elseif a1_2 == 12 then
                    TweenService:Create(
                        (shared.barTile(a1.frameBox, "RKT")).LoadingBar,
                        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
                        {Size = UDim2.new(1, 0, 0, 0)}
                    ):Play()
                end
            end

            return nil
        end)
        table.insert(shared.heliConns, v1)
    end,
}