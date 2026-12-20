-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.MessageCreatorModules.UnknownMessage
-- Decompile time: 0.81 ms

local Parent_2 = script.Parent.Parent
require(Parent_2:WaitForChild("ChatSettings"))

local Util = require(script.Parent:WaitForChild("Util"))

function CreateUnknownMessageLabel(a1) -- Line: 13
    print("No message creator for message: " .. a1.Message)
end

local v1 = {[Util.KEY_MESSAGE_TYPE] = "UnknownMessage"}
v1[Util.KEY_CREATOR_FUNCTION] = CreateUnknownMessageLabel

return v1