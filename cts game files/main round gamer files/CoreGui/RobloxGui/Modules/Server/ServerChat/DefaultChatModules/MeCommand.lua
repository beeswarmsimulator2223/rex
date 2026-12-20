-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerChat.DefaultChatModules.MeCommand
-- Decompile time: 0.78 ms

local ClientChatModules = game:GetService("Chat"):WaitForChild("ClientChatModules")
local ChatConstants = require(ClientChatModules:WaitForChild("ChatConstants"))
local ChatSettings = require(ClientChatModules:WaitForChild("ChatSettings"))

return function(a1) -- Line: 10; upvalues: ChatSettings (val), ChatConstants (val)
    if ChatSettings and ChatSettings.AllowMeCommand then
        a1:RegisterFilterMessageFunction(
            "me_command",
            function(a1, a2, a3) -- Line: 13; upvalues: ChatConstants (upval)
                local Message = a2.Message

                if Message and string.sub(Message, 1, 4):lower() == "/me " then
                    a2.MessageType = ChatConstants.MessageTypeMeCommand
                end
            end
        )
    end
end