-- Script path: game:GetService("Chat").ChatModules.MeCommand
-- Decompile time: 1.58 ms

local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local u15 = require(ClientChatModules:WaitForChild("ChatConstants"))
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))

return function(a1) -- Line: 6; upvalues: ChatSettings (val), u15 (val)
    if ChatSettings and ChatSettings.AllowMeCommand then
        a1:RegisterFilterMessageFunction(
            "me_command",
            function(a1, a2, a3) -- Line: 9; upvalues: u15 (upval)
                local Message = a2.Message

                if Message and string.sub(Message, 1, 4):lower() == "/me " then
                    a2.MessageType = u15.MessageTypeMeCommand
                end
            end
        )
    end
end