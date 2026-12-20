-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Hooks.useIsExperienceInviteRetryBlocked
-- Decompile time: 1.74 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local useSignalState = require(Parent.SignalsReact).useSignalState
local GetExperienceInviteRetryAfterStore = require(SquadsCore.Stores.GetExperienceInviteRetryAfterStore)

return function(a1)
    -- Line: 15
    -- upvalues: GetExperienceInviteRetryAfterStore (val), useSignalState (val)
    -- types: a1: string?
    local v1 = useSignalState((GetExperienceInviteRetryAfterStore(false)).getBlockedSquadId)
    local v2 = false

    if a1 ~= nil then
        v2 = v1 == a1
    end

    return v2
end