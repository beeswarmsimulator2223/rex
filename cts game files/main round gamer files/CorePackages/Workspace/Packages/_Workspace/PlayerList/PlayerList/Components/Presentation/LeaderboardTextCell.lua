-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.LeaderboardTextCell
-- Decompile time: 2.21 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text

return React.memo(function(a1) -- Line: 20; upvalues: React (val), View (val), Text (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "clip",
            Size = UDim2.fromOffset(a1.width, a1.rowHeight),
            LayoutOrder = a1.layoutOrder,
        },
        {
            Text = React.createElement(
                Text,
                {
                    Text = a1.text,
                    tag = a1.textTag or "size-full text-body-small text-align-x-left content-default",
                }
            ),
        }
    )
end)