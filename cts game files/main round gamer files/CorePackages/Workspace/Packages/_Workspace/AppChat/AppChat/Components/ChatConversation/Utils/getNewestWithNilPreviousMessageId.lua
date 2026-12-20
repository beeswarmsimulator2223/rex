-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.getNewestWithNilPreviousMessageId
-- Decompile time: 0.92 ms

local AppChat = script:FindFirstAncestor("AppChat")
local getDeepValue = require(AppChat.Utils.getDeepValue)

return function(a1) -- Line: 4; upvalues: getDeepValue (val)
    local v1 = getDeepValue(a1, "keys")
    local v2 = getDeepValue(a1, "values")

    for k, v in pairs(v1) do
        if v2[v] and v2[v].previousMessageId == nil then
            return v
        end
    end

    return nil
end