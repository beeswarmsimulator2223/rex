-- Script path: game:GetService("Chat").ChatScript.ChatMain.MessageSender
-- Decompile time: 0.99 ms

local v1 = {}
local Parent = script.Parent
local u3 = {}
u3.__index = u3

function u3.SendMessage(a1, a2, a3) -- Line: 8
    a1.SayMessageRequest:FireServer(a2, a3)
end

function u3.RegisterSayMessageFunction(a1, a2) -- Line: 12
    a1.SayMessageRequest = a2
end

function v1.new() -- Line: 16; upvalues: u3 (val)
    local v1 = setmetatable(
        {},
        u3
    )
    v1.SayMessageRequest = nil

    return v1
end

return v1.new()