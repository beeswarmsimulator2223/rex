-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupPageFrame.GroupPageFrame
-- Decompile time: 1.26 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local GroupPageFrameContext = require(Groups.Contexts.GroupPageFrameContext)
local GroupPageFrameView = require(script.Parent.GroupPageFrameView)
local useGroupPageFrameViewModel = require(script.Parent.useGroupPageFrameViewModel)

return React.memo(function(a1)
    -- Line: 14
    -- upvalues: useGroupPageFrameViewModel (val), React (val), GroupPageFrameContext (val), GroupPageFrameView (val)
    local v1 = useGroupPageFrameViewModel(a1)
    return React.createElement(
        GroupPageFrameContext.Provider,
        {value = v1.frameContext},
        {Frame = React.createElement(GroupPageFrameView, v1.view)}
    )
end)