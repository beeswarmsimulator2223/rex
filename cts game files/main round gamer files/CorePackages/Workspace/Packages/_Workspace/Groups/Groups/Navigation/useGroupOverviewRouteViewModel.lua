-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Navigation.useGroupOverviewRouteViewModel
-- Decompile time: 1.42 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)

return function(a1)
    -- Line: 15
    -- upvalues: useGroupsWrapperContext (val), React (val), getGroupSduiPageConfig (val)
    -- types: a1: string?
    local u2 = useGroupsWrapperContext()
    local useMemo = React.useMemo
    local v1 = {u2.userId, a1}
    local v2 = useMemo(
        function() -- Line: 17; upvalues: getGroupSduiPageConfig (upval), u2 (val), a1 (val)
            return getGroupSduiPageConfig.getGroupSduiPageConfig("overview", u2.userId, a1)
        end,
        v1
    )

    return {groupId = if not v2 then nil else v2.groupId}
end