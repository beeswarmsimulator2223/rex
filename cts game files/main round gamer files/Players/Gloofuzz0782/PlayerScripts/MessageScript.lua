-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.MessageScript
-- Decompile time: 1.43 ms

local Message = game.ReplicatedStorage:WaitForChild("Message")
local Message_TZ = game.ReplicatedStorage:WaitForChild("Message_TZ")
local Prompt = require(game.ReplicatedStorage:WaitForChild("Prompt"))

Message_TZ:FireServer((math.floor(((tick()) - (os.time())) / 3600 + 0.5)))
task.wait(5)

Prompt.Send({
    Title = "Need help?",
    Text = "Press F1/Tap the \"Help\" button for a quick start on how the game works",
    Icon = "rbxassetid://5862224149",
    Duration = 5,
    Button1 = "OK",
})

Message.OnClientEvent:Connect(function(a1, a2) -- Line: 19; upvalues: Prompt (val)
    if not a1 then
    else
        local v1 = tick() + a2[2]

        while true do
            Prompt.Send({
                Icon = "rbxassetid://9441432403",
                Duration = 8,
                Title = (math.ceil(v1 - (tick()))) .. "s to shutdown!",
                Text = a2[1],
            })

            task.wait(10)
        end
    end
end)

game.ReplicatedStorage:WaitForChild("Server2ClientChat").OnClientEvent:Connect(function(a1) -- Line: 35
    game.TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage(a1)
end)

;(game.ReplicatedStorage:WaitForChild("SendNotif")).OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 39
    -- upvalues: Prompt (val)
    Prompt.Send({Duration = 5, Title = a1, Text = a2, Icon = a3})
end)