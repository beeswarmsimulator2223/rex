-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Sheet.CommentsSheetContainer
-- Decompile time: 1.43 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local CommentsSheetView = require(script.Parent.CommentsSheetView)
local useCommentsSheetViewModel = require(script.Parent.useCommentsSheetViewModel)
local useHideTabBarWhileOpen = require(Moments.ExperienceDetailsSheet.Sheet.useHideTabBarWhileOpen)
local FFlagMomentsTabsBehindModalScrim = require(Moments.Flags.FFlagMomentsTabsBehindModalScrim)

local function TabBarVisibilityController() -- Line: 14; upvalues: useHideTabBarWhileOpen (val)
    useHideTabBarWhileOpen(true)
    return nil
end

return React.memo(function()
    -- Line: 19
    -- upvalues: useCommentsSheetViewModel (val), React (val), CommentsSheetView (val)
    -- upvalues: FFlagMomentsTabsBehindModalScrim (val), TabBarVisibilityController (val)
    local v1 = useCommentsSheetViewModel()
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v2 = {Sheet = React.createElement(CommentsSheetView, v1)}
    v2.TabBarVisibilityController = if FFlagMomentsTabsBehindModalScrim then
        nil
    else
        if not v1.isOpen then nil else React.createElement(TabBarVisibilityController)

    return createElement(Fragment, nil, v2)
end)