-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SearchBar.useDefaultSearchQuery
-- Decompile time: 1.58 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local createSearchQueryStore = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

return function(a1) -- Line: 17; upvalues: React (val), createSearchQueryStore (val)
    local v1 = {a1}
    local u6 = React.useMemo(
        function() -- Line: 18; upvalues: a1 (val), createSearchQueryStore (upval)
            return a1 or createSearchQueryStore()
        end,
        v1
    )
    local v2 = u6.useDraftQuery()
    v1 = u6.useDebouncedQuery()
    local v3 = {u6, a1}

    React.useEffect(
        function() -- Line: 24; upvalues: a1 (val), u6 (val)
            return function() -- Line: 25; upvalues: a1 (upval), u6 (upval)
                if a1 == nil then
                    u6.destroy()
                end
            end
        end,
        v3
    )

    return {clear = u6.clear, debouncedQuery = v1, query = v2, setQuery = u6.setQuery}
end