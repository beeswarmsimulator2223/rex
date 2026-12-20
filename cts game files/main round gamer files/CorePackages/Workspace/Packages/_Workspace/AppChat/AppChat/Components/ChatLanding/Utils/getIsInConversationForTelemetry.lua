-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.Utils.getIsInConversationForTelemetry
-- Decompile time: 1.43 ms

local AppChat = script:FindFirstAncestor("AppChat")
local EnumScreens = require(AppChat.EnumScreens)
local getCurrentRoute = require(script.Parent.getCurrentRoute)

return function(a1) -- Line: 11; upvalues: getCurrentRoute (val), EnumScreens (val)
    local v1
    local v2 = a1

    while v2 do
        if not v2._dangerouslyGetParent then
            break
        end

        v1 = v2._dangerouslyGetParent()

        if not v1 then
            break
        end

        v2 = v1
    end

    v1 = if not v2 then nil else getCurrentRoute(v2.state)
    local v3 = false

    if v1 ~= nil then
        v3 = v1.routeName == EnumScreens.ChatConversation
    end

    return v3
end