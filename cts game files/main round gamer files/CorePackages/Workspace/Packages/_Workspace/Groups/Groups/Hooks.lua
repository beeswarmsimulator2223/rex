-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks
-- Decompile time: 1.26 ms

local _script = script
local Parent = script:FindFirstAncestor("Groups").Parent
local FFlagEnableGroupSidebarSdui = (require(Parent.SharedFlags)).FFlagEnableGroupSidebarSdui
local FFlagEnableGroupOverviewPane = (require(Parent.SharedFlags)).FFlagEnableGroupOverviewPane
local v1 = {
    useGroupsListData = require(_script.useGroupsListData),
    useMembersFollowersLabel = require(_script.useMembersFollowersLabel),
    useGroupsAnalytics = require(_script.useGroupsAnalytics),
    useFocusReturn = require(_script.useFocusReturn),
    useGroupHeaderBackAction = require(_script.useGroupHeaderBackAction),
}
v1.useWebViewReturn = if not FFlagEnableGroupOverviewPane then
    nil
else
    if not FFlagEnableGroupSidebarSdui then nil else require(_script.useWebViewReturn)
v1.useFocusSignal = require(_script.useFocusSignal)

return v1