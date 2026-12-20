-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.Other.UnibarLeftFrame.LeftFrame.settings.Background.LocalScript
-- Decompile time: 0.85 ms

local u12 = game.Players.LocalPlayer.PlayerGui:WaitForChild("GameGui"):WaitForChild("newsettings")
game:GetService("UserInputService")

local __G = _G

function __G.closesettings() -- Line: 6; upvalues: u12 (val)
    u12.Visible = false
    _G.settingsshowing = u12.Visible
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 11; upvalues: u12 (val)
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