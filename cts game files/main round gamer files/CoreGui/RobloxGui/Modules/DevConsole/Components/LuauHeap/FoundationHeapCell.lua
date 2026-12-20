-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.FoundationHeapCell
-- Decompile time: 0.98 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Constants = require(script.Parent.Parent.Parent.Constants)

return function(a1) -- Line: 15; upvalues: Constants (val), React (val), Foundation (val); types: a1: table
    local ValueCellWidth = Constants.LuauHeapFormatting.ValueCellWidth
    return React.createElement(
        Foundation.View,
        {
            tag = "padding-x-small clip",
            Size = UDim2.fromScale(if a1.column ~= 1 then ValueCellWidth else 1 - ValueCellWidth * (a1.columnCount - 1), 1),
            LayoutOrder = a1.column,
        },
        a1.children
            or {
                Text = React.createElement(
                    Foundation.Text,
                    {
                        tag = "size-full text-caption-small text-no-wrap text-align-x-left text-truncate-end content-default",
                        Text = a1.text,
                        RichText = not a1.isHeader,
                    }
                ),
            }
    )
end