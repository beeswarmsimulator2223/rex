-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Reducers.IsBlockedByMe
-- Decompile time: 1.53 ms

local PlayerContextualMenu = script:FindFirstAncestor("PlayerContextualMenu")
local Parent = PlayerContextualMenu.Parent
local Rodux = require(Parent.Rodux)
local Dash = require(Parent.Dash)
local Blocking = require(PlayerContextualMenu.Http.Blocking)
local createReducer = Rodux.createReducer
local v1 = {}

v1[Blocking.GetBlockedUsers.Succeeded.name] = function(a1, a2) -- Line: 12
    local blockedUsers = a2.responseBody and a2.responseBody.blockedUsers or {}
    local v1 = {}

    for i, v in ipairs(blockedUsers) do
        v1[(tostring(v.userId))] = true
    end

    return v1
end

v1[Blocking.BlockUserById.Succeeded.name] = function(a1, a2) -- Line: 21; upvalues: Dash (val)
    return Dash.join(
        a1,
        {[(tostring(a2.namedIds.users))] = true}
    )
end

v1[Blocking.UnblockUserById.Succeeded.name] = function(a1, a2) -- Line: 27; upvalues: Dash (val)
    return Dash.join(
        a1,
        {[(tostring(a2.namedIds.users))] = false}
    )
end

return createReducer(
    {},
    v1
)