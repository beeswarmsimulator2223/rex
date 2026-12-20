-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventTimer
-- Decompile time: 17.47 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
require(VirtualEvents.Parent.GraphQLServer)

local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local formatDate = require(VirtualEvents.Common.formatDate)
local getVirtualEventDates = require(VirtualEvents.Common.getVirtualEventDates)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local u39 = utf8.char(8226)

return function(a1)
    -- Line: 19
    -- upvalues: useStyle (val), useLocalization (val), React (val), getVirtualEventDates (val), StyledTextLabel (val)
    -- upvalues: formatDate (val), u39 (val)
    -- types: a1: table
    local v1 = useStyle()
    local v2 = useLocalization({cancelled = "Feature.VirtualEvents.EventCancelledText"})
    local v3 = a1.virtualEvent.eventStatus == "cancelled"
    local useMemo = React.useMemo
    local v4 = {a1.virtualEvent}
    local v5 = useMemo(
        function() -- Line: 26; upvalues: getVirtualEventDates (upval), a1 (val)
            return getVirtualEventDates(a1.virtualEvent)
        end,
        v4
    )
    local createElement = React.createElement
    local v6 = {}
    local cancelled = if not v3 then
        ("%s %s %s"):format(formatDate(v5.startDate), u39, (formatDate(v5.endDate)))
    else
        v2.cancelled
    v6.text = cancelled
    v6.automaticSize = Enum.AutomaticSize.XY
    v6.fontStyle = v1.Font.CaptionHeader
    local Alert = if not v3 then v1.Theme.TextMuted else v1.Theme.Alert
    v6.colorStyle = Alert

    return createElement(StyledTextLabel, v6)
end