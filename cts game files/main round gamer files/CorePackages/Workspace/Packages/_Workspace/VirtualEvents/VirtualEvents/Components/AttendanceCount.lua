-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.AttendanceCount
-- Decompile time: 3.45 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local formatNumberWithShortUnits = require(VirtualEvents.Common.formatNumberWithShortUnits)

require(VirtualEvents.Parent.VirtualEventsState)

local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local u39 = Images["icons/status/games/people-playing_small"]
local u43 = UDim.new(0, 6)

return function(a1)
    -- Line: 25
    -- upvalues: useStyle (val), useLocalization (val), React (val), u43 (val), ImageSetLabel (val), u39 (val)
    -- upvalues: StyledTextLabel (val), formatNumberWithShortUnits (val)
    -- types: a1: table
    local v1 = useStyle()
    local v2 = useLocalization({
        interested = "Feature.VirtualEvents.AttendanceBeforeEvent",
        attendingNow = "Feature.VirtualEvents.AttendanceDuringEvent",
    })
    local v3 = a1.eventStatus == "Ongoing"

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = a1.layoutOrder,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = u43,
                }
            ),
            Icon = React.createElement(
                ImageSetLabel,
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(18, 18),
                    Image = u39,
                    ImageColor3 = v1.Theme.IconEmphasis.Color,
                }
            ),
            Label = React.createElement(
                StyledTextLabel,
                {
                    layoutOrder = 2,
                    fontStyle = v1.Font.Header1,
                    colorStyle = v1.Theme.TextEmphasis,
                    text = ("%s %s"):format(formatNumberWithShortUnits(if not v3 then a1.interested else a1.attending), if not v3 then v2.interested else v2.attendingNow),
                }
            ),
        }
    )
end