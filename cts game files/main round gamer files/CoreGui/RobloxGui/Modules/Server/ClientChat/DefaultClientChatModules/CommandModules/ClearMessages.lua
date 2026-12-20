-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.CommandModules.ClearMessages
-- Decompile time: 1.04 ms

local Util = require(script.Parent:WaitForChild("Util"))

function ProcessMessage(a1, a2, a3) -- Line: 8
    if string.sub(a1, 1, 4):lower() ~= "/cls" and string.sub(a1, 1, 6):lower() ~= "/clear" then
        return false
    end

    local CurrentChannel = a2:GetCurrentChannel()

    if CurrentChannel then
        CurrentChannel:ClearMessageLog()
    end

    return true
end

local v1 = {}
v1[Util.KEY_COMMAND_PROCESSOR_TYPE] = Util.COMPLETED_MESSAGE_PROCESSOR
v1[Util.KEY_PROCESSOR_FUNCTION] = ProcessMessage

return v1