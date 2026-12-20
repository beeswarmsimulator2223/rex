-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.BaseMenu.BaseMenuGroup
-- Decompile time: 1.97 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local BaseMenuContext = require(script.Parent.BaseMenuContext)
local BaseMenuDivider = require(script.Parent.BaseMenuDivider)
local BaseMenuTitleItem = require(script.Parent.BaseMenuTitleItem)
local View = require(Foundation.Components.View)
local u28 = {XSmall = "padding-xsmall", Small = "padding-small", Medium = "padding-small", Large = "padding-small"}

return function(a1)
    -- Line: 27
    -- upvalues: React (val), BaseMenuContext (val), BaseMenuDivider (val), View (val), u28 (val)
    -- upvalues: BaseMenuTitleItem (val)
    -- types: a1: table
    local v1 = React.useContext(BaseMenuContext)
    local LayoutOrder = a1.LayoutOrder

    return React.createElement(
        React.Fragment,
        nil,
        {
            Divider = if LayoutOrder == 1 then
                nil
            else
                React.createElement(
                    BaseMenuDivider,
                    {LayoutOrder = LayoutOrder * 2 - 1}
                ),
            Group = React.createElement(
                View,
                {
                    LayoutOrder = LayoutOrder * 2,
                    tag = ("col gap-xxsmall size-full-0 auto-y %*"):format(u28[v1.size]),
                },
                {
                    Title = if not a1.title then
                        nil
                    else
                        React.createElement(
                            BaseMenuTitleItem,
                            {
                                text = a1.title,
                                size = v1.size,
                                menuHasLeading = a1.menuHasLeading,
                                menuHasCheck = a1.menuHasCheck,
                            }
                        ),
                    Items = React.createElement(React.Fragment, nil, a1.children),
                }
            ),
        }
    )
end