-- Script path: game:GetService("TextChatService").WeatherCommand.WeatherCommandScript
-- Decompile time: 1.67 ms

local LocalPlayer = (game:GetService("Players")).LocalPlayer
script.Parent.Triggered:Connect(function() -- Line: 3; upvalues: LocalPlayer (val)
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        and LocalPlayer.PlayerGui:FindFirstChild("Admin")

    if PlayerGui then
        PlayerGui:SetAttribute("open", not (PlayerGui:GetAttribute("open")))
    end
end)