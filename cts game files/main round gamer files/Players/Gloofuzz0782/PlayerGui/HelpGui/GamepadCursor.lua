-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.HelpGui.GamepadCursor
-- Decompile time: 0.78 ms

script.Parent.Changed:Connect(function(a1) -- Line: 1
    if a1 == "Enabled" then
        if script.Parent.Enabled then
            (game:GetService("GamepadService")):EnableGamepadCursor(script.Parent.BG)
            return
        end

        game:GetService("GamepadService"):DisableGamepadCursor()
    end
end)