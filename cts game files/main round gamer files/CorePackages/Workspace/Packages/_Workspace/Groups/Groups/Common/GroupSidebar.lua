-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.GroupSidebar
-- Decompile time: 1.17 ms

local Groups = script:FindFirstAncestor("Groups")
local constants = require(Groups.Common.constants)

require(Groups.Stores.createGroupSidebarState)

return table.freeze({
    Context = require(Groups.Contexts.GroupSidebarContext),
    actions = require(Groups.Navigation.groupSidebarActions),
    destinations = require(Groups.Navigation.groupDestinations),
    useAnalytics = require(Groups.Hooks.useGroupSidebarAnalytics),
    useSection = require(Groups.Hooks.useGroupSidebarSection),
    listSize = constants.SIDEBAR_LIST_SIZE,
    foldSearchText = require(Groups.Common.foldSearchText),
    getEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier),
    isValidGroupId = require(Groups.Common.getGroupSduiPageConfig).isValidGroupId,
})