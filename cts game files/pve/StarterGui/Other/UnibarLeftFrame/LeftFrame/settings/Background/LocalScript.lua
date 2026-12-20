-- Script path: game:GetService("StarterGui").Other.UnibarLeftFrame.LeftFrame.settings.Background.LocalScript
-- Decompile time: 7.26 ms

local u12 = game.Players.LocalPlayer.PlayerGui:WaitForChild("GameGui"):WaitForChild("newsettings")
game:GetService("UserInputService")

script.Parent.MouseButton1Click:Connect(function() -- Line: 6; upvalues: u12 (val)
    u12.Visible = not u12.Visible

    if shared.zoomed then
        shared.zoomed.Value = false

        if shared.storeZoom then
            shared.zoom = shared.storeZoom
        end

        if shared.baseFov then
            shared.fov = shared.baseFov
        end
    end

    _G.settingsshowing = u12.Visible
    script.Parent.focus.Visible = false
end)