-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Conversations.Selectors.selectUsersTyping
-- Decompile time: 1.25 ms

local AppChat = script:FindFirstAncestor("AppChat")
local getDeepValue = require(AppChat.Utils.getDeepValue)

return function(a1, a2) -- Line: 5; upvalues: getDeepValue (val)
    local v1 = getDeepValue(a1, string.format("ChatAppReducer.Conversations.%s", a2 or ""))

    if v1 and v1.usersTyping and a1.Users then
        local v2 = {}

        for k, v in pairs(v1.usersTyping) do
            if k ~= a1.LocalUserId and v then
                table.insert(v2, a1.Users[k])
            end
        end

        return v2
    end

    return {}
end