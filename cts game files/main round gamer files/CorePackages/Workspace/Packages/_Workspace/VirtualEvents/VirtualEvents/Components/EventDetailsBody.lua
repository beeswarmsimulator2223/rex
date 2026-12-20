-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventDetailsBody
-- Decompile time: 20.55 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local Foundation = require(VirtualEvents.Parent.Foundation)

require(VirtualEvents.Parent.GraphQLServer)

local Text = require(VirtualEvents.Parent.AppCommonLib).Text
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local formatDate = require(VirtualEvents.Common.formatDate)
local getVirtualEventDates = require(VirtualEvents.Common.getVirtualEventDates)
local getEventCategory = require(VirtualEvents.Common.getEventCategory)
local AttendanceChip = require(VirtualEvents.Components.AttendanceChip)
local DescriptionExpander = require(VirtualEvents.Components.DescriptionExpander)

require(VirtualEvents.Parent.VirtualEventsState)

local useTokens = Foundation.Hooks.useTokens
local Text_2 = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize

return function(a1)
    -- Line: 36
    -- upvalues: useTokens (val), React (val), Text (val), getEventCategory (val), getVirtualEventDates (val)
    -- upvalues: useLocalization (val), AttendanceChip (val), Text_2 (val), DescriptionExpander (val), Icon (val)
    -- upvalues: IconSize (val), formatDate (val)
    -- types: a1: table
    local v1 = useTokens()
    local useMemo = React.useMemo
    local v2 = {a1.virtualEvent.description}
    local v3 = useMemo(
        function() -- Line: 39; upvalues: a1 (val), Text (upval)
            if a1.virtualEvent.description == nil then
                return nil
            end

            return Text.Trim(a1.virtualEvent.description)
        end,
        v2
    )
    local useMemo_2 = React.useMemo
    local v4 = {a1.virtualEvent}
    local v5 = useMemo_2(
        function() -- Line: 46; upvalues: getEventCategory (upval), a1 (val)
            return getEventCategory(a1.virtualEvent)
        end,
        v4
    )
    local useMemo_3 = React.useMemo
    local v6 = {a1.virtualEvent}
    v2 = useMemo_3(
        function() -- Line: 50; upvalues: getVirtualEventDates (upval), a1 (val)
            return getVirtualEventDates(a1.virtualEvent)
        end,
        v6
    )
    v4 = useLocalization({
        interested = "Feature.VirtualEvents.AttendanceBeforeEvent",
        newContent = "Feature.VirtualEvents.Label.NewContent",
        itemDrop = "Feature.VirtualEvents.Label.ItemDrop",
        newSeason = "Feature.VirtualEvents.Label.NewSeason",
        newLocation = "Feature.VirtualEvents.Label.NewLocation",
        newMap = "Feature.VirtualEvents.Label.NewMap",
        moreLevels = "Feature.VirtualEvents.Label.MoreLevels",
        newFeature = "Feature.VirtualEvents.Label.NewFeature",
        earlyAccess = "Feature.VirtualEvents.Label.EarlyAccess",
        expansion = "Feature.VirtualEvents.Label.Expansion",
        challenge = "Feature.VirtualEvents.Label.Challenge",
        quest = "Feature.VirtualEvents.Label.Quest",
        festival = "Feature.VirtualEvents.Label.Festival",
    })
    local createElement = React.createElement
    local v7 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1)}
    local v10 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 8),
            }
        ),
    }
    v10.EventAttendace = React.createElement(
        AttendanceChip,
        {LayoutOrder = 1, virtualEvent = a1.virtualEvent, eventStatus = a1.eventStatus}
    )
    v10.EventTitle = React.createElement(
        Text_2,
        {
            LayoutOrder = 2,
            RichText = true,
            TextWrapped = false,
            Size = UDim2.new(1, 0, 0, 0),
            Text = a1.virtualEvent.title,
            TextTruncate = Enum.TextTruncate.None,
            AutomaticSize = Enum.AutomaticSize.Y,
            textStyle = v1.Color.Content.Emphasis,
            fontStyle = v1.Typography.TitleLarge,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
    )
    v10.Description = if not v3 or v3 == "" then
        nil
    else
        React.createElement(
            DescriptionExpander,
            {
                layoutOrder = 3,
                description = v3,
                width = a1.containerSize.X - 32 - 16,
                maxHeight = a1.containerSize.Y * 0.3,
                isExpanded = a1.isExpanded,
                setIsExpanded = a1.setIsExpanded,
            }
        )
    v10.EventCategory = if not v5 or not v4[v5] then
        nil
    else
        React.createElement(
            "Frame",
            {
                LayoutOrder = 4,
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 6),
                    }
                ),
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = "icons/common/poi_small",
                        size = IconSize.Small,
                        style = v1.Color.Content.Emphasis,
                    }
                ),
                Label = React.createElement(
                    Text_2,
                    {
                        LayoutOrder = 2,
                        TextWrapped = false,
                        Text = v4[v5],
                        TextTruncate = Enum.TextTruncate.None,
                        textStyle = v1.Color.Content.Emphasis,
                        fontStyle = v1.Typography.BodyLarge,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                ),
            }
        )
    v10.EventTime = if a1.eventStatus ~= "Upcoming" then
        nil
    else
        React.createElement(
            "Frame",
            {
                LayoutOrder = 5,
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 6),
                    }
                ),
                Icon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = "icons/actions/calendar_small",
                        size = IconSize.Small,
                        style = v1.Color.Content.Emphasis,
                    }
                ),
                Label = React.createElement(
                    Text_2,
                    {
                        LayoutOrder = 2,
                        TextWrapped = false,
                        Text = formatDate(v2.startDate, true),
                        TextTruncate = Enum.TextTruncate.None,
                        textStyle = v1.Color.Content.Emphasis,
                        fontStyle = v1.Typography.BodyLarge,
                        TextXAlignment = Enum.TextXAlignment.Left,
                    }
                ),
            }
        )
    v8.BodyContainer = createElement_2("Frame", v9, v10)

    return createElement("Frame", v7, v8)
end