-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.CommandModules.GetVersion
-- Decompile time: 1.27 ms

local Util = require(script.Parent:WaitForChild("Util"))
local ChatConstants = require(script.Parent.Parent:WaitForChild("ChatConstants"))
local v1 = {}
v1[Util.KEY_COMMAND_PROCESSOR_TYPE] = Util.COMPLETED_MESSAGE_PROCESSOR

v1[Util.KEY_PROCESSOR_FUNCTION] = function(a1, a2, a3) -- Line: 9; upvalues: Util (val), ChatConstants (val)
    if string.sub(a1, 1, 8):lower() ~= "/version"
        and string.sub(a1, 1, 9):lower() ~= "/version " then
        return false
    end

    Util:SendSystemMessageToSelf(
        string.format("This experience is running chat version [%d.%d.%s].", ChatConstants.MajorVersion, ChatConstants.MinorVersion, ChatConstants.BuildVersion),
        a2:GetCurrentChannel(),
        {}
    )

    return true
end

return v1