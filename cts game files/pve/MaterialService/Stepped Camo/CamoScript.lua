-- Script path: game:GetService("MaterialService")["Stepped Camo"].CamoScript
-- Decompile time: 2.60 ms

local LocalFuncs = require(game.ReplicatedStorage.LocalFuncs)
script.Parent.MouseButton1Click:Connect(function() -- Line: 2; upvalues: LocalFuncs (val)
    if not script.Parent:FindFirstChild("LockFrame") then
        game.ReplicatedStorage.ValueXChange:FireServer(math.random(), game.Players.LocalPlayer.UserId * #game.Players.LocalPlayer.Name * 15244 * shared.tim, "Camo", script.Parent.Name)

        local _next = next
        local colourAll = shared.colourAll
        local v1 = nil

        for k, v in _next, colourAll, v1 do
            if k ~= 1 then
                for k2, i in next, v do
                    i.MaterialVariant = script.Parent.Name
                end
            end
        end

        LocalFuncs.PlaySound("Paint")
    end
end)