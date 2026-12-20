-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventHostedBy
-- Decompile time: 2.83 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Cryo = require(VirtualEvents.Parent.Cryo)
local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local EventHostName = require(VirtualEvents.Components.EventHostName)

require(VirtualEvents.Parent.VirtualEventsState)

local Foundation = require(VirtualEvents.Parent.Foundation)
local useCursor = Foundation.Hooks.useCursor
local Cell = UIBlox.App.Table.Cell
local CellHeadDetail = UIBlox.App.Table.CellHeadDetail
local CellTailDescription = UIBlox.App.Table.CellTailDescription
local useStyle = UIBlox.Core.Style.useStyle
local u49 = {}
u49.size = UDim2.new(1, 0, 0, 52)

return function(a1)
    -- Line: 29
    -- upvalues: Cryo (val), u49 (val), useStyle (val), useLocalization (val), useCursor (val), Foundation (val)
    -- upvalues: React (val), Cell (val), CellHeadDetail (val), CellTailDescription (val), EventHostName (val)
    -- types: a1: table
    local u7 = Cryo.Dictionary.join(u49, a1)
    local v1 = useStyle()

    return (React.createElement(
        Cell,
        {
            userInteractionEnabled = true,
            horizontalPadding = 0,
            layoutWraps = true,
            selectionCursor = useCursor(Foundation.Enums.CursorType.RoundedRect),
            size = u7.size,
            onActivated = React.useCallback(
                function() -- Line: 38; upvalues: u7 (ref)
                    if u7.onActivated then
                        u7.onActivated(u7.host)
                    end
                end,
                {u7}
            ),
            head = React.createElement(
                CellHeadDetail,
                {
                    labelText = (useLocalization({hostedBy = "Feature.VirtualEvents.HostedByLabel"})).hostedBy,
                    labelTextColor = v1.Theme.TextDefault,
                    labelTextFont = v1.Font.Body,
                }
            ),
            tail = React.createElement(
                CellTailDescription,
                {
                    text = "",
                    showArrow = true,
                    renderTextOverride = function() -- Line: 57; upvalues: React (upval), EventHostName (upval), u7 (ref)
                        return React.createElement(
                            EventHostName,
                            {host = u7.host}
                        )
                    end,
                }
            ),
        }
    ))
end