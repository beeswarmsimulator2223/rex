-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.Other.UnibarLeftFrame.LeftFrame.quickchat.Background.LocalScript
-- Decompile time: 0.52 ms

script.Parent.MouseButton1Click:Connect(function() -- Line: 1
    if _G.togglequickchat then
        _G.togglequickchat()
    end
end)

while task.wait(3) do
    if _G.LAST_INPUT == Enum.UserInputType.MouseMovement
        and script.Parent:FindFirstChild("key") then
        script.Parent.key.Visible = true

        if _G.getKeybind then
            script.Parent.key.Text = _G.getKeybind("togglequickchat")
        end
    end
end