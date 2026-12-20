-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.populateUserIdsWithState
-- Decompile time: 0.65 ms

local AppChat = script:FindFirstAncestor("AppChat")
local populateListFromIds = require(AppChat.SocialLibraries).populate.populateListFromIds
local getDeepValue = require(AppChat.Utils.getDeepValue)

return function(a1, a2) -- Line: 12; upvalues: getDeepValue (val), populateListFromIds (val)
    return populateListFromIds(
        a2,
        getDeepValue(a1, "Users") or {}
    )
end