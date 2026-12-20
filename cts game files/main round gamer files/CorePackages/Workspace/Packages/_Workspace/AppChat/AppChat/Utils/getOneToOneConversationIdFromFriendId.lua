-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getOneToOneConversationIdFromFriendId
-- Decompile time: 0.76 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.Models.ConversationChannels)

return function(a1, a2) -- Line: 8; types: a1: table, a2: string
    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        if j and j.type == "one_to_one" and j.participants then
            for k, n in j.participants do
                if n == a2 then
                    return i
                end
            end
        end
    end

    return nil
end