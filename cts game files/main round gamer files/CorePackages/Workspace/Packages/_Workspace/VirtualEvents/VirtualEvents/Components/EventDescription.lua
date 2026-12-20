-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventDescription
-- Decompile time: 7.58 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local Skeleton = (require(VirtualEvents.Parent.Foundation)).Skeleton
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local ExperienceTileV3 = UIBlox.App.Tile.ExperienceTileV3
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local u41 = UDim2.new(0, 150, 0, 210)

return function(a1)
    -- Line: 28
    -- upvalues: useStyle (val), useLocalization (val), useTextSizeOffset (val), u41 (val), React (val)
    -- upvalues: StyledTextLabel (val), Skeleton (val), ExperienceTileV3 (val)
    -- types: a1: table
    local v1 = useStyle()
    local v2 = useLocalization({header = "Feature.VirtualEvents.DescriptionLabel"})
    local createElement = React.createElement
    local v3 = {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY}
    local v4 = {
        Layout = React.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 32)}
        ),
        DescriptionHeader = React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 0,
                text = v2.header,
                automaticSize = Enum.AutomaticSize.XY,
                fontStyle = v1.Font.Header1,
                colorStyle = v1.Theme.TextEmphasis,
            }
        ),
    }
    local v5 = if not a1.description then
        React.createElement(
            Skeleton,
            {Size = UDim2.new(1, 0, 0, v1.Font.BaseSize)}
        )
    else
        React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 1,
                text = a1.description,
                automaticSize = Enum.AutomaticSize.XY,
                fontStyle = v1.Font.Body,
                colorStyle = v1.Theme.TextDefault,
            }
        )
    v4.Description = v5
    v4.ExperienceTileWrapper = React.createElement(
        "Frame",
        {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            Size = u41 + UDim2.fromOffset(0, (useTextSizeOffset()) * 2),
        },
        {
            ExperienceTile = React.createElement(
                ExperienceTileV3,
                {
                    experienceName = a1.experienceName,
                    thumbnail = a1.experienceThumbnail,
                    onActivated = a1.onExperienceTileActivated,
                    styleProps = {overlayColors = {Hover = v1.Theme.BackgroundOnHover}},
                }
            ),
        }
    )

    return createElement("Frame", v3, v4)
end