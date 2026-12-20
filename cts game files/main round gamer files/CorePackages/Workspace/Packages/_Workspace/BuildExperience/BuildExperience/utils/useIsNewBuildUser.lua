-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useIsNewBuildUser
-- Decompile time: 4.94 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetBuildUserHistoryStore = require(BuildExperience.Stores.GetBuildUserHistoryStore)
local useSignalState = SignalsReact.useSignalState

return function(a1) -- Line: 14; upvalues: GetBuildUserHistoryStore (val), React (val), useSignalState (val)
    local u3 = a1

    if not u3 then
        u3 = GetBuildUserHistoryStore()
    end

    local v1 = {u3}
    React.useEffect(
        function() -- Line: 17; upvalues: u3 (val)
            u3.refresh()
        end,
        v1
    )

    return useSignalState(u3.getIsNewBuildUser)
end