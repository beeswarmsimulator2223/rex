-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Common.sendSystemMessage
-- Decompile time: 1.22 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local TextChatService = game:GetService("TextChatService")
local Constants = require(ChatLineReporting.Common.Constants)

local function findTextChannel(a1) -- Line: 8; upvalues: TextChatService (val); types: a1: string
    local v1 = TextChatService:FindFirstChild(a1, true)

    while not v1 do
        wait()

        v1 = TextChatService:FindFirstChild(a1, true)
    end

    return v1
end

function sendSystemMessage(a1) -- Line: 17; upvalues: findTextChannel (val), Constants (val); types: a1: string
    if a1 then
        findTextChannel(Constants.ChannelTypes.System):DisplaySystemMessage(a1)
    end
end

return sendSystemMessage