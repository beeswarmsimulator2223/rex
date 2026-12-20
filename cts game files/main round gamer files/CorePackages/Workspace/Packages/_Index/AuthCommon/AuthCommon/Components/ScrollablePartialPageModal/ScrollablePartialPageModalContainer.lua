-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.ScrollablePartialPageModal.ScrollablePartialPageModalContainer
-- Decompile time: 0.66 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local React = require(Parent.React)
local ScrollablePartialPageModalView = require(script.Parent.ScrollablePartialPageModalView)
local useScrollablePartialPageModalViewModel = require(script.Parent.useScrollablePartialPageModalViewModel)

return function(a1)
    -- Line: 13
    -- upvalues: useScrollablePartialPageModalViewModel (val), React (val), ScrollablePartialPageModalView (val)
    return React.createElement(ScrollablePartialPageModalView, (useScrollablePartialPageModalViewModel(a1)))
end