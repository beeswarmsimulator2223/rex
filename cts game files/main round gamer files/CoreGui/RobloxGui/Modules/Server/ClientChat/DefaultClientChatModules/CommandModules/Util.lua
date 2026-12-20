-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.CommandModules.Util
-- Decompile time: 1.21 ms

local Parent_2 = script.Parent.Parent
local ChatConstants = require(Parent_2:WaitForChild("ChatConstants"))
local v1 = {}
local u10 = {}
u10.__index = u10

function u10.SendSystemMessageToSelf(a1, a2, a3, a4) -- Line: 31; upvalues: ChatConstants (val)
    a3:AddMessageToChannel({
        ID = -1,
        SpeakerUserId = 0,
        IsFiltered = true,
        OriginalChannel = a3.Name,
        MessageLength = string.len(a2),
        MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(a2)),
        Message = a2,
        MessageType = ChatConstants.MessageTypeSystem,
        Time = os.time(),
        ExtraData = a4,
    })
end

function v1.new() -- Line: 50; upvalues: u10 (val)
    local v1 = setmetatable(
        {},
        u10
    )
    v1.COMMAND_MODULES_VERSION = 1
    v1.KEY_COMMAND_PROCESSOR_TYPE = "ProcessorType"
    v1.KEY_PROCESSOR_FUNCTION = "ProcessorFunction"
    v1.IN_PROGRESS_MESSAGE_PROCESSOR = 0
    v1.COMPLETED_MESSAGE_PROCESSOR = 1

    return v1
end

return v1.new()