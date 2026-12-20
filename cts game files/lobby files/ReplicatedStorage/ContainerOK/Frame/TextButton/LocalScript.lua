-- Script path: game:GetService("ReplicatedStorage").ContainerOK.Frame.TextButton.LocalScript
-- Decompile time: 0.87 ms

local LocalFuncs = require(game.ReplicatedStorage.LocalFuncs)
local u5 = false
local u6 = false

script.Parent.MouseButton1Click:Connect(function() -- Line: 6; upvalues: u6 (ref), LocalFuncs (val), u5 (ref)
    if not shared.battleclicked and not u6 then
        u6 = true
        LocalFuncs.PlaySound("Click2")

        script.Parent.TextLabel.Text = "Saving..."
        u5 = true

        game.ReplicatedStorage.JoinServer:FireServer(script.Parent.Parent.Parent.Name)
    end
end)

game.ReplicatedStorage.JoinServer.OnClientEvent:Connect(function(a1) -- Line: 16; upvalues: u5 (ref)
    if a1 == "NormalTrue" and u5 then
        script.Parent.TextLabel.Text = "Joining..."
    end
end)