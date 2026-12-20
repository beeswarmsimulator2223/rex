-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useGroupsListData
-- Decompile time: 1.89 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local createGroupsListStore = require(Groups.Stores.createGroupsListStore)

require(Groups.Common.Types)

return function(a1)
    -- Line: 31
    -- upvalues: React (val), createGroupsListStore (val), SignalsReact (val)
    -- types: a1: string?
    local u5 = React.useMemo(
        function() -- Line: 33; upvalues: createGroupsListStore (upval)
            return createGroupsListStore()
        end,
        {}
    )
    local v1 = SignalsReact.useSignalState(u5.getState)
    local v2 = {u5, a1}

    React.useEffect(
        function() -- Line: 41; upvalues: a1 (val), u5 (val)
            if a1 and a1 ~= "" then
                u5.fetchGroups(a1)
                return function() -- Line: 49; upvalues: u5 (upval)
                    u5.reset()
                end
            end

            u5.reset()
        end,
        v2
    )

    return v1
end