-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Indicator.RateCount
-- Decompile time: 8.77 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Label = require(Parent_2.Core.ImageSet.ImageSetComponent).Label
local Cryo = require(Parent_3.Cryo)

require(Parent.Style.StyleTypes)

local validateColorInfo = require(Parent_2.Core.Style.Validator.validateColorInfo)
local Images = require(Parent.ImageSet.Images)
local IconButton = require(Parent.Button.IconButton)
local getIconSize = require(Parent.ImageSet.getIconSize)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local withStyle = require(Parent_2.Core.Style.withStyle)
local VoteStates = require(Parent_4.Enum.VoteStates)
local u62 = Images["icons/status/games/rating_large"]
local u63 = Images["icons/actions/vote/voteDownOff"]
local u64 = Images["icons/actions/vote/voteDownOn"]
local u65 = Images["icons/actions/vote/voteUpOff"]
local u66 = Images["icons/actions/vote/voteUpOn"]
local u67 = {
    containerSpacingTop = 12,
    containerSpacingTrailing = 12,
    containerSpacingBottom = 12,
    containerSpacingLeading = 12,
    containerBorderRadius = 8,
    containerGap = 12,
    statWidgetContainerGap = 12,
    statWidgetDataGap = 0,
    buttonGroupGap = 12,
    buttonSize = 44,
}
u67.statWidgetIconSize = getIconSize(IconSize.Large)
u67.buttonIconSizeEnum = IconSize.Medium
local v1 = Roact.PureComponent:extend("RateCount")
v1.validateProps = t.strictInterface({
    position = t.optional(t.UDim2),
    layoutOrder = t.optional(t.integer),
    anchorPoint = t.optional(t.Vector2),
    width = t.optional(t.integer),
    height = t.optional(t.integer),
    rateText = t.optional(t.string),
    rateLabel = t.optional(t.string),
    voteState = t.optional(VoteStates.isEnumValue),
    onVoteDownActivated = t.optional(t.callback),
    onVoteUpActivated = t.optional(t.callback),
    styleProps = t.optional(
        t.strictInterface({
            containerSpacingTop = t.optional(t.integer),
            containerSpacingTrailing = t.optional(t.integer),
            containerSpacingBottom = t.optional(t.integer),
            containerSpacingLeading = t.optional(t.integer),
            containerBorderRadius = t.optional(t.integer),
            containerBackgroundColor = t.optional(validateColorInfo),
            containerGap = t.optional(t.integer),
            statWidgetContainerGap = t.optional(t.integer),
            statWidgetIconSize = t.optional(t.integer),
            statWidgetIconContentColor = t.optional(validateColorInfo),
            statWidgetDataGap = t.optional(t.integer),
            statWidgetDataContentColor = t.optional(validateColorInfo),
            statWidgetDataLabelContentColor = t.optional(validateColorInfo),
            buttonGroupGap = t.optional(t.integer),
            buttonSize = t.optional(t.integer),
            buttonIconSizeEnum = t.optional(IconSize.isEnumValue),
        })
    ),
})
v1.defaultProps = {height = 72, rateText = "", rateLabel = "", voteState = VoteStates.notVoted}

function v1.init(a1) -- Line: 151
    function a1.onVoteDownActivated() -- Line: 152; upvalues: a1 (val)
        local onVoteDownActivated = a1.props.onVoteDownActivated

        if onVoteDownActivated then
            onVoteDownActivated()
        end
    end

    function a1.onVoteUpActivated() -- Line: 159; upvalues: a1 (val)
        local onVoteUpActivated = a1.props.onVoteUpActivated

        if onVoteUpActivated then
            onVoteUpActivated()
        end
    end
end

function v1.render(a1)
    -- Line: 167
    -- upvalues: VoteStates (val), withStyle (val), Cryo (val), u67 (val), getIconSize (val), Roact (val), Label (val)
    -- upvalues: u62 (val), GenericTextLabel (val), IconButton (val), u64 (val), u63 (val), u66 (val), u65 (val)
    local position = a1.props.position
    local layoutOrder = a1.props.layoutOrder
    local anchorPoint = a1.props.anchorPoint
    local width = a1.props.width
    local height = a1.props.height
    local u25 = if not width then
        UDim2.new(1, 0, 0, height)
    else
        UDim2.new(0, width, 0, height)
    local rateText = a1.props.rateText
    local rateLabel = a1.props.rateLabel
    local voteState = a1.props.voteState
    local u36 = voteState == VoteStates.votedDown
    local u41 = voteState == VoteStates.votedUp

    return (withStyle(function(a1_2)
        -- Line: 187
        -- upvalues: Cryo (upval), u67 (upval), a1 (val), getIconSize (upval), Roact (upval), u25 (ref), position (val)
        -- upvalues: anchorPoint (val), layoutOrder (val), Label (upval), u62 (upval), GenericTextLabel (upval)
        -- upvalues: rateText (val), rateLabel (val), IconButton (upval), u36 (val), u64 (upval), u63 (upval), u41 (val)
        -- upvalues: u66 (upval), u65 (upval)
        local join = Cryo.Dictionary.join
        local styleProps = a1.props.styleProps or {}
        local v1 = join(u67, styleProps)
        local containerSpacingLeading = v1.containerSpacingLeading
        local containerSpacingTrailing = v1.containerSpacingTrailing
        local containerBorderRadius = v1.containerBorderRadius
        local containerBackgroundColor = v1.containerBackgroundColor
            or a1_2.Theme.BackgroundContrast
        local containerGap = v1.containerGap
        local statWidgetContainerGap = v1.statWidgetContainerGap
        local statWidgetIconSize = v1.statWidgetIconSize
        local statWidgetIconContentColor = v1.statWidgetIconContentColor or a1_2.Theme.IconEmphasis
        local statWidgetDataGap = v1.statWidgetDataGap
        local statWidgetDataContentColor = v1.statWidgetDataContentColor or a1_2.Theme.TextEmphasis
        local statWidgetDataLabelContentColor = v1.statWidgetDataLabelContentColor
            or a1_2.Theme.TextEmphasis
        local buttonGroupGap = v1.buttonGroupGap
        local buttonSize = v1.buttonSize
        local buttonIconSizeEnum = v1.buttonIconSizeEnum
        local v2 = -(statWidgetIconSize
            + math.max(getIconSize(buttonIconSizeEnum, a1_2), buttonSize) * 2
            + statWidgetContainerGap
            + containerGap
            + buttonGroupGap)
        local createElement = Roact.createElement
        local v3 = {
            BorderSizePixel = 0,
            Size = u25,
            Position = position,
            AnchorPoint = anchorPoint,
            BackgroundColor3 = containerBackgroundColor.Color,
            BackgroundTransparency = containerBackgroundColor.Transparency,
            LayoutOrder = layoutOrder,
        }
        local v4 = {
            RoundCorner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, containerBorderRadius)}
            ),
        }
        v4.ListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, containerGap),
            }
        )
        v4.Padding = Roact.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, containerSpacingLeading),
                PaddingRight = UDim.new(0, containerSpacingTrailing),
            }
        )
        v4.Icon = Roact.createElement(
            Label,
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(statWidgetIconSize, statWidgetIconSize),
                Image = u62,
                ImageColor3 = statWidgetIconContentColor.Color,
                ImageTransparency = statWidgetIconContentColor.Transparency,
            }
        )
        v4.TextSection = Roact.createElement(
            "Frame",
            {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, v2, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                ListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                        Padding = UDim.new(0, statWidgetDataGap),
                    }
                ),
                RateText = Roact.createElement(
                    GenericTextLabel,
                    {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        Text = rateText,
                        colorStyle = statWidgetDataContentColor,
                        fontStyle = a1_2.Font.Title,
                    }
                ),
                RateLabel = Roact.createElement(
                    GenericTextLabel,
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        Text = rateLabel,
                        colorStyle = statWidgetDataLabelContentColor,
                        fontStyle = a1_2.Font.CaptionHeader,
                    }
                ),
            }
        )
        local createElement_10 = Roact.createElement
        local v5 = {
            layoutOrder = 3,
            showBackground = true,
            size = UDim2.fromOffset(buttonSize, buttonSize),
        }
        v5.icon = u36 and u64 or u63
        v5.iconColor3 = a1_2.Theme.IconEmphasis.Color
        v5.iconSize = buttonIconSizeEnum
        v5.onActivated = a1.onVoteDownActivated
        v4.VoteDown = createElement_10(IconButton, v5)
        local createElement_11 = Roact.createElement
        v5 = {
            layoutOrder = 4,
            showBackground = true,
            size = UDim2.fromOffset(buttonSize, buttonSize),
        }
        v5.icon = u41 and u66 or u65
        v5.iconColor3 = a1_2.Theme.IconEmphasis.Color
        v5.iconSize = buttonIconSizeEnum
        v5.onActivated = a1.onVoteUpActivated
        v4.VoteUp = createElement_11(IconButton, v5)

        return createElement("Frame", v3, v4)
    end))
end

return v1