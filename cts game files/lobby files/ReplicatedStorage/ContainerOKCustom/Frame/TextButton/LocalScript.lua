-- Script path: game:GetService("ReplicatedStorage").ContainerOKCustom.Frame.TextButton.LocalScript
-- Decompile time: 1.42 ms

local Pass = script.Parent.Parent.Parent.Frame2.Pass
local u11 = require(game.ReplicatedStorage.LocalFuncs)
local u12 = false
local u13 = false

script.Parent.MouseButton1Click:Connect(function() -- Line: 8; upvalues: u13 (ref), Pass (val), u11 (val), u12 (ref)
    if not shared.battleclicked and not u13 then
        u13 = true

        if Pass.Visible == false then
            u11.PlaySound("Click2")

            script.Parent.TextLabel.Text = "Saving..."
            u12 = true

            game.ReplicatedStorage.JoinServer:FireServer(script.Parent.Parent.Parent.Name, "custom")

            return
        end

        u12 = true
        game.ReplicatedStorage.JoinServer:FireServer(script.Parent.Parent.Parent.Name, "custom", Pass.Text)
    end
end)

game.ReplicatedStorage.JoinServer.OnClientEvent:Connect(function(a1)
    -- Line: 23
    -- upvalues: u12 (ref), u13 (ref), u11 (val)
    if a1 == "CustomTrue" and u12 then
        script.Parent.TextLabel.Text = "Joining..."
        return
    end

    if a1 == "CustomFalse" and u12 then
        u12 = false
        u13 = false

        u11.PlaySound("Error")

        script.Parent.TextLabel.Text = "Wrong Pass!"
        task.wait(1)

        script.Parent.TextLabel.Text = "Join"
    end
end)