-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.Selectors.selectChatUserEntryModelList
-- Decompile time: 3.00 ms

local v1
local AppChat = script:FindFirstAncestor("AppChat")
local populateUserWithState = require(AppChat.Users.populateUserWithState)
local Logger = require(script.Parent.Parent.Logger)

return function(a1, a2, a3) -- Line: 5; upvalues: populateUserWithState (val), Logger (val); types: a3: table?
    local v1, v2, v3
    local v4 = {}
    local v5 = a3

    for k, v in pairs(a2) do
        v1 = a1.Users[v]
        v2 = if not v5 then nil else v5[k]

        if not v1 then
            Logger:warning("user is required in selectChatUserEntryModelList")
        else
            v3 = populateUserWithState(v6, v1, v2)
            v4[v1.id] = v3
        end
    end

    return v4
end