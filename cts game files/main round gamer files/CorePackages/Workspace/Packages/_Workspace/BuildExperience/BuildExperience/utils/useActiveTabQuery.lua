-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useActiveTabQuery
-- Decompile time: 0.85 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

return function(a1, a2) -- Line: 12; upvalues: React (val); types: a2: boolean
    local v1 = a1.useDebouncedQuery()
    local v2 = React.useRef("")

    if a2 then
        v2.current = v1
    end

    return v2.current
end