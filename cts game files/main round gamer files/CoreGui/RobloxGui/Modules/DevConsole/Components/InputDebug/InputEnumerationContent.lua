-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.InputDebug.InputEnumerationContent
-- Decompile time: 2.63 ms

local CorePackages = game:GetService("CorePackages")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local InputDebugTable = require(script.Parent.InputDebugTable)
local InputDebugUtils = require(script.Parent.InputDebugUtils)
local InputDebugConstants = require(script.Parent.InputDebugConstants)
local Root = Foundation.Accordion.Root
local Item = Foundation.Accordion.Item
local Text = Foundation.Text
local View = Foundation.View

return function(a1)
    -- Line: 20
    -- upvalues: InputDebugUtils (val), React (val), Item (val), InputDebugTable (val), InputDebugConstants (val)
    -- upvalues: View (val), Text (val), Root (val)
    -- types: a1: table
    local OtherDeviceCellWidths, createElement_3, createElement_4, title, v1, v2, v3
    local v4 = InputDebugUtils.buildEnumerationDisplay(a1.devices)
    local v5 = {}

    for i, v in ipairs(v4.sections) do
        title = v.title
        createElement_3 = React.createElement
        v1 = {
            isExpanded = true,
            id = v.title,
            text = string.format("%s (%d)", v.title, #v.devices),
            LayoutOrder = i,
        }
        v2 = {}
        createElement_4 = React.createElement
        v3 = {headers = v.headers}
        OtherDeviceCellWidths = if not v.showUsage then
            InputDebugConstants.DeviceCellWidths
        else
            InputDebugConstants.OtherDeviceCellWidths
        v3.cellWidths = OtherDeviceCellWidths
        v3.rows = v.rows
        v3.emptyText = v.emptyText
        v2.Table = createElement_4(InputDebugTable, v3)
        v5[title] = (createElement_3(Item, v1, v2))
    end

    return React.createElement(
        View,
        {tag = "col gap-small size-full-0 auto-y"},
        {
            Header = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-title-medium text-align-x-left content-emphasis",
                    LayoutOrder = 1,
                    Text = v4.header,
                }
            ),
            Sections = React.createElement(
                Root,
                {LayoutOrder = 2},
                v5
            ),
        }
    )
end