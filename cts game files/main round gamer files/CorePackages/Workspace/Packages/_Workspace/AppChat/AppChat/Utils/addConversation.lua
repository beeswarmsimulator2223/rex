-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.addConversation
-- Decompile time: 1.93 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Conversation = require(AppChat.Models.Conversation)
local Immutable = (require(Parent.AppCommonLib)).Immutable

return function(a1, a2) -- Line: 8; upvalues: Conversation (val), Immutable (val)
    if a2.conversationType == Conversation.Type.ONE_TO_ONE_CONVERSATION then
        local v1 = Conversation.IdForFakeOneOnOne(a2.participants)

        if a1[v1] ~= nil then
            a1 = Immutable.Set(a1, v1, nil)
        end
    end

    if not a1[a2.id] then
        return Immutable.Set(a1, a2.id, a2)
    end

    return a1
end