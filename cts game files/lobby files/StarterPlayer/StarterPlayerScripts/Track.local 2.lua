-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["Track.local 2"]
-- Decompile time: 4.32 ms

local LocalPlayer = game.Players.LocalPlayer

local function yup(a1, a2) -- Line: 3
    task.wait(0.2)

    local v1 = nil

    if a1 and not a1:GetAttribute("heli") and not a1:GetAttribute("plane") then
        local Hull = a1:WaitForChild("Hull", 10)
        local HullStr = a1:WaitForChild("HullStr", 10)

        if Hull and HullStr then
            local v2, v3, v4
            local v5 = os.clock() + 10

            while true do
                if HullStr.Value == "" then
                    if not (v5 < os.clock()) and v2.Parent then
                        task.wait()
                        continue
                    end

                    return
                end

                if Hull:FindFirstChild(HullStr.Value) then
                    break
                end

                if not (v5 < os.clock()) and v2.Parent then
                    task.wait()
                    continue
                end

                return
            end

            local BabadooFolder = if not a2 then
                game.ReplicatedStorage.BabadooFolder_garage
            else
                game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder

            if v2:GetAttribute("Server") then
                BabadooFolder = game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder
            end

            v5 = os.clock() + 5

            while true do
                v3 = v2:FindFirstChild("Hull")
                v4 = v3 and v3:FindFirstChild(v2.HullStr.Value)

                if v4 and v4:GetAttribute("TracksType") ~= nil then
                    break
                end

                if v5 < os.clock() or not v2.Parent then
                    break
                end

                task.wait()
            end

            if not v4 then
                return
            end

            if v4:GetAttribute("TracksType") == "FrontAndRear" then
                v1 = require(BabadooFolder.BabadooFR)
            elseif v4:GetAttribute("TracksType") == "FrontOnly" then
                v1 = require(BabadooFolder.BabadooF)
            elseif v4:GetAttribute("TracksType") == "RearOnly" then
                v1 = require(BabadooFolder.BabadooR)
            elseif v4:GetAttribute("TracksType") == "None" then
                v1 = require(BabadooFolder.Babadoo)
            elseif v4:GetAttribute("TracksType") == "FrontAndRearRollers" then
                if v4.Name == "Object 490 Platform" or v2.HullStr.Value == "EXM-2AG/117" then
                    require(BabadooFolder.BabadooFRRollerTEST2).createBaba(v2)
                end

                v1 = require(BabadooFolder.BabadooFRRoller)
            elseif v4:GetAttribute("TracksType") == "FrontRollers" then
                v1 = require(BabadooFolder.BabadooFRoller)
            elseif v4:GetAttribute("TracksType") == "ReturnRollers" then
                v1 = require(BabadooFolder.BabadooReturnRoller)
            end

            if v1 then
                if not v2:WaitForChild("HullNode", 10) or not v2:WaitForChild("WheelsFolder", 10) then
                    return
                end

                if v2.Parent then
                    v1.createBaba(v2)
                end
            end
        end
    end
end

game.ReplicatedStorage.Ready.OnClientEvent:Connect(function(a1) -- Line: 78; upvalues: yup (val)
    task.defer(function() -- Line: 79; upvalues: a1 (val), yup (upval)
        local v1 = os.clock() + 5

        while true do
            if workspace.Vehicles:FindFirstChild(a1.Name) then
                break
            end

            if workspace.VehiclesGarage:FindFirstChild(a1.Name) then
                return yup(a1)
            end

            task.wait(0.1)

            if v1 < os.clock() then
                return
            end
        end

        return yup(a1, true)
    end)
end)