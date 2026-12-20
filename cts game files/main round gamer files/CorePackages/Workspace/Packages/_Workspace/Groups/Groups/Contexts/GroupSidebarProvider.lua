-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Contexts.GroupSidebarProvider
-- Decompile time: 1.49 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local GroupSidebarContext = require(script.Parent.GroupSidebarContext)
local createGroupSidebarState = require(Groups.Stores.createGroupSidebarState)
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui

return function(a1)
    -- Line: 19
    -- upvalues: FFlagEnableGroupSidebarSdui (val), React (val), createGroupSidebarState (val)
    -- upvalues: GroupSidebarContext (val)
    -- types: a1: table
    local resetKey = if not FFlagEnableGroupSidebarSdui then nil else a1.resetKey
    local useMemo = React.useMemo
    local v1 = {
        resetKey,
        a1.initialGroupId,
        a1.initialExpanded,
        a1.revealGroupId,
        a1.enterFrom,
    }
    local u15 = useMemo(
        function() -- Line: 22; upvalues: createGroupSidebarState (upval), a1 (val)
            return createGroupSidebarState(a1.initialGroupId, a1.initialExpanded, a1.revealGroupId, a1.enterFrom)
        end,
        v1
    )
    local v2 = {u15}

    React.useEffect(
        function() -- Line: 30; upvalues: u15 (val)
            return u15.dispose
        end,
        v2
    )

    return React.createElement(
        GroupSidebarContext.Provider,
        {value = u15},
        a1.children
    )
end