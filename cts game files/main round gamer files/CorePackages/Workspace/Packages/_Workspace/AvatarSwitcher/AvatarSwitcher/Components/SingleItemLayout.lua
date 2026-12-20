-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.SingleItemLayout
-- Decompile time: 1.23 ms

local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return function(a1) -- Line: 16; upvalues: React (val), Foundation (val); types: a1: table
    return (React.createElement(
        Foundation.View,
        {tag = "size-full-full col"},
        {
            Header = React.createElement(
                Foundation.View,
                {tag = "auto-y size-full-0 shrink-0 padding-bottom-small", LayoutOrder = 1},
                {HeaderSlot = a1.headerSlot}
            ),
            Content = React.createElement(
                Foundation.View,
                {tag = "size-full-0 fill", LayoutOrder = 2},
                {ContentSlot = a1.contentSlot}
            ),
        }
    ))
end