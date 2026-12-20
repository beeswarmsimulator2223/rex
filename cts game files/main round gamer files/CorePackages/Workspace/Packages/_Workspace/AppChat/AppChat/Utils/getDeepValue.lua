-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getDeepValue
-- Decompile time: 0.75 ms

local AppChat = script:FindFirstAncestor("AppChat")
local FFlagAppChatGetDeepValuePreserveFalse = require(AppChat.Flags.FFlagAppChatGetDeepValuePreserveFalse)
local getDeepValue2_2 = require(script.Parent.getDeepValue2)

if FFlagAppChatGetDeepValuePreserveFalse then
    return getDeepValue2_2
end

return function(a1, a2) -- Line: 29; types: a2: string
    local v1 = a1

    for i, v in ipairs(a2:split(".")) do
        if not v1[v] then
            return nil
        end

        v1 = v1[v]
    end

    return v1
end