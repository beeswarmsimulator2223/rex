-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.BugBashReport.BugBashReportButton
-- Decompile time: 1.93 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local GetBugBashReportStore = require(FriendsCalling.Stores.GetBugBashReportStore)
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 20
    -- upvalues: GetBugBashReportStore (val), React (val), IconButton (val), IconName (val), InputSize (val)
    -- types: a1: table
    local open = GetBugBashReportStore(false).open
    local createElement = React.createElement
    local v1 = {isCircular = true, icon = IconName.Bug}
    local size = a1.size or InputSize.Medium
    v1.size = size
    v1.onActivated = open
    v1.testId = a1.testId or "friends-calling-bug-bash-open"
    v1.LayoutOrder = a1.LayoutOrder

    return createElement(IconButton, v1)
end