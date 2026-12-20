-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["QMessage.local 2"]
-- Decompile time: 1.76 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Message5 = ReplicatedStorage:WaitForChild("Message5")
local ToastNotifications = require(ReplicatedStorage:WaitForChild("ToastNotifications"))

Message5.OnClientEvent:Connect(function(a1, a2, a3) -- Line: 6; upvalues: ToastNotifications (val)
    if not a2 then
        warn("QMESSAGE:", "ARG #2 NIL")
        return
    end

    local success, err = pcall(function()
        -- Line: 12
        -- upvalues: ToastNotifications (upval), a1 (val), a2 (val), a3 (val)
        ToastNotifications.CreateToast(math.floor((tick()) * 1000), a1 or "Server Message", a2, a3 or "rbxassetid://3944670656", Color3.fromRGB(255, 149, 0), 20)
    end)

    if not success then
        warn("QMESSAGE:", err)
    end
end)