-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.ReplicateTracks
-- Decompile time: 5.39 ms

local LocalPlayer = game:GetService("Players").LocalPlayer

local function yup(a1) -- Line: 3; types: a1: userdata
    local v1 = nil
    local v2 = a1.Hull[a1.HullStr.Value]

    task.wait(1)

    if v2:GetAttribute("Wheeled") == true then
        v1 = require(game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder.BabadooWheels)
    elseif v2:GetAttribute("TracksType") == "FrontAndRear" then
        v1 = require(game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder.BabadooFR)
    elseif v2:GetAttribute("TracksType") == "FrontOnly" then
        v1 = require(game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder.BabadooF)
    elseif v2:GetAttribute("TracksType") == "RearOnly" then
        v1 = require(game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder.BabadooR)
    elseif v2:GetAttribute("TracksType") == "None" then
        v1 = require(game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder.Babadoo)
    elseif v2:GetAttribute("TracksType") == "FrontAndRearRollers" then
        if a1.HullStr.Value == "Object 490 Platform" or a1.HullStr.Value == "EXM-2AG/117" then
            require(game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder.BabadooFRRollerTEST2).createBaba(a1)
        end

        v1 = require(game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder.BabadooFRRoller)
    elseif v2:GetAttribute("TracksType") == "FrontRollers" then
        v1 = require(game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder.BabadooFRoller)
    elseif v2:GetAttribute("TracksType") == "ReturnRollers" then
        v1 = require(game.ReplicatedStorage.VehicleModuleScripts.BabadooFolder.BabadooReturnRoller)
    end

    if v1 then
        v1.createBaba(a1)

        local u127 = false
        local u128 = nil
        u128 = (a1.ChildRemoved:Connect(function(a1_2) -- Line: 36; upvalues: u127 (ref), u128 (ref), a1 (val)
            if a1_2.Name == "HullNode" and not u127 then
                u127 = true

                if u128 then
                    u128:Disconnect()
                end

                local Tracks = a1:FindFirstChild("Tracks")

                if Tracks then
                    for i, v in ipairs(Tracks:GetDescendants()) do
                        if v:IsA("BasePart") then
                            v:Destroy()
                        end
                    end
                end
            end
        end))
    end
end

local _next = next
local Children, Children_2 = workspace.Vehicles:GetChildren()

for k, v in _next, Children, Children_2 do
    if not v:GetAttribute("heli") and not v:GetAttribute("plane") and not v:GetAttribute("hover") then
        task.defer(function() -- Line: 57; upvalues: v (val), yup (val)
            task.wait(2)

            if workspace.Vehicles:FindFirstChild(v.Name) and v:FindFirstChild("HullNode") then
                yup(v)
            end

            return nil
        end)
    end
end

game.ReplicatedStorage.Ready.OnClientEvent:Connect(function(a1) -- Line: 68; upvalues: yup (val)
    task.defer(function() -- Line: 69; upvalues: a1 (val), yup (upval)
        task.wait(2)

        if not workspace.Vehicles:FindFirstChild(a1.Name) then
            return nil
        end

        if not (workspace.Vehicles:FindFirstChild(a1.Name)):GetAttribute("heli")
            and not (workspace.Vehicles:FindFirstChild(a1.Name)):GetAttribute("plane")
            and not (workspace.Vehicles:FindFirstChild(a1.Name)):GetAttribute("hover") then
            if a1:FindFirstChild("HullNode") then
                yup(a1)
            end

            return nil
        end
    end)
end)

;(LocalPlayer:GetAttributeChangedSignal("CrewRole")):Connect(function()
    -- Line: 85
    -- upvalues: LocalPlayer (val), yup (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local u19 = Vehicles

    if u19 then
        u19 = Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name)
    end

    if u19
        and u19:FindFirstChild("HullNode")
        and not u19:GetAttribute("heli")
        and not u19:GetAttribute("plane")
        and not u19:GetAttribute("hover") then
        task.delay(
            1.5,
            function() -- Line: 91; upvalues: u19 (val), yup (upval)
                if u19.Parent and u19:FindFirstChild("HullNode") then
                    yup(u19)
                end
            end
        )
    end
end)