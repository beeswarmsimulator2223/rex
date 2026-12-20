-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["MessageScript.local 2"]
-- Decompile time: 3.20 ms

local Message = game.ReplicatedStorage:WaitForChild("Message")
local PlusUltra = game.ReplicatedStorage.PlusUltra
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local u27 = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")
local u44 = require(game.ReplicatedStorage:WaitForChild("Prompt"))
local u45 = nil

;(game.ReplicatedStorage:WaitForChild("PlaytimeReward")).OnClientEvent:Connect(function()
    -- Line: 13
    -- upvalues: u45 (ref), u27 (val), Notifications (val)
    if not u45 or 3 <= tick() - u45 then
        u45 = tick()
        u27.New(
            Notifications,
            "Earn 🎫 1 Wheel Spin Ticket every <u>30 minutes</u> of play time in Battles!",
            true,
            {TextColor3 = Color3.fromRGB(139, 228, 255)}
        )

        u27.New(
            Notifications,
            "(Every re-spin resets the wheel)",
            true,
            {TextColor3 = Color3.fromRGB(116, 190, 255)}
        )

        u27.New(
            Notifications,
            "Wheel Spin Tickets <u>cannot</u> be purchased",
            true,
            {TextColor3 = Color3.fromRGB(255, 172, 166)}
        )

        u27.New(
            Notifications,
            "<u>Cannot earn Wheel Spin Tickets in Custom Servers</u>",
            true,
            {TextColor3 = Color3.fromRGB(255, 156, 131)}
        )
    end
end)

Message.OnClientEvent:Connect(function(a1, a2) -- Line: 23; upvalues: u44 (val)
    if not a1 then
    else
        local v1 = tick() + a2[2]

        while true do
            u44.Send({
                Icon = "rbxassetid://9441432403",
                Duration = 8,
                Title = (math.ceil(v1 - (tick()))) .. "s to shutdown!",
                Text = a2[1],
            })

            task.wait(10)
        end
    end
end)

PlusUltra.OnClientEvent:Connect(function(a1, a2) -- Line: 39; upvalues: u44 (val)
    if a2 then
        u44.Send({Text = "", Duration = 5, Title = a1})
        return
    end

    local v1 = {"Woah!!", "What!!", "How...", "ZAMN!!", "OMG!!", "😱😱😱", "No way...", "AAAAAAAAAAAA"}
    u44.Send({
        Icon = "rbxassetid://131735627",
        Duration = 10,
        Title = v1[math.random(1, #v1)],
        Text = "You got " .. a1 .. " from a crate!",
    })
end)