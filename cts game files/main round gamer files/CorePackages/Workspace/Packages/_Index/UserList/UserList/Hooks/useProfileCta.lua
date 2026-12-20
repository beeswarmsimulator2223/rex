-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useProfileCta
-- Decompile time: 1.35 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ProfileCtaService = require(Parent.ProfileCtaService)

require(UserList.Common.Types)

local ProfileCTAService = ProfileCtaService.ProfileCTAService
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 18
    -- upvalues: React (val), ProfileCTAService (val), useSignalState (val)
    -- types: a1: string
    local v1 = {a1}
    local v2 = React.useMemo(
        function() -- Line: 19; upvalues: ProfileCTAService (upval), a1 (val)
            return ProfileCTAService.getProfileCTA(a1)
        end,
        v1
    )

    return (useSignalState(v2.data)), (useSignalState(v2.status))
end