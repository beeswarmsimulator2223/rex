-- Script path: game:GetService("StarterGui").HelpGui.GamepadCursor
-- Decompile time: 0.70 ms

script.Parent.Changed:Connect(function(a1) -- Line: 1
    if a1 == "Enabled" then
        if script.Parent.Enabled then
            (game:GetService("GamepadService")):EnableGamepadCursor(script.Parent.BG)
            return
        end

        game:GetService("GamepadService"):DisableGamepadCursor()
    end
end)