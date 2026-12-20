-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.DetailsPageTitleContent
-- Decompile time: 5.28 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local UIBlox = require(Parent.UIBlox)
local withStyle = UIBlox.Core.Style.withStyle
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local GetTextSize = require(Parent.Style).GetTextSize
local v1 = Roact.PureComponent:extend("DetailsPageTitleContent")
v1.validateProps = t.strictInterface({
    titleText = t.optional(t.string),
    subTitleText = t.optional(t.string),
    renderInfoContent = t.optional(t.callback),
    layoutOrder = t.optional(t.number),
    verticalAlignment = t.optional(t.enum(Enum.VerticalAlignment)),
})

function v1.init(a1) -- Line: 27; upvalues: GetTextSize (val)
    a1.state = {}

    function a1.onContainerSizeChange(a1_2) -- Line: 31; upvalues: a1 (val)
        a1:setState(function(a1, a2) -- Line: 32; upvalues: a1_2 (val)
            return {containerWidth = a1_2.AbsoluteSize.X}
        end)
    end

    function a1.getTextSize(a1, a2, a3) -- Line: 38; upvalues: GetTextSize (upval)
        return GetTextSize(a1, a2.RelativeSize * a3.Font.BaseSize, a2.Font, (Vector2.new(10000, 10000)))
    end
end

function v1.render(a1) -- Line: 46; upvalues: withStyle (val), Roact (val), StyledTextLabel (val)
    return withStyle(function(a1_2) -- Line: 47; upvalues: a1 (val), Roact (upval), StyledTextLabel (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local v1 = UDim2.new(0, 0, 1, 0)

        if a1.props.titleText then
            local v2 = a1.getTextSize(a1.props.titleText, Font.Title, a1_2)
            local v3 = v2.Y * 1
            v1 = if a1.state.containerWidth == nil then
                UDim2.new(0, 0, 0, v3)
            else
                if not (a1.state.containerWidth <= v2.X) then
                    UDim2.new(0, 0, 0, v3)
                else
                    UDim2.new(0, 0, 0, v3 * 2)
        end

        local createElement = Roact.createElement
        local v4 = {Size = UDim2.fromScale(1, 0), BackgroundTransparency = 1}
        v4[Roact.Change.AbsoluteSize] = a1.onContainerSizeChange
        v4.AutomaticSize = Enum.AutomaticSize.Y
        v4.LayoutOrder = a1.props.layoutOrder
        local v5 = {
            ListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    VerticalAlignment = a1.props.verticalAlignment,
                }
            ),
        }
        local v6 = a1.props.titleText
            and Roact.createElement(
                StyledTextLabel,
                {
                    lineHeight = 1,
                    fluidSizing = false,
                    layoutOrder = 1,
                    richText = false,
                    text = a1.props.titleText,
                    size = v1,
                    automaticSize = Enum.AutomaticSize.X,
                    fontStyle = Font.Title,
                    colorStyle = Theme.TextEmphasis,
                    textTruncate = Enum.TextTruncate.AtEnd,
                }
            )
            or nil
        v5.Title = v6
        v6 = a1.props.subTitleText
            and Roact.createElement(
                StyledTextLabel,
                {
                    layoutOrder = 2,
                    richText = false,
                    text = a1.props.subTitleText,
                    fontStyle = Font.Header2,
                    colorStyle = Theme.TextMuted,
                    automaticSize = Enum.AutomaticSize.XY,
                }
            )
            or nil
        v5.SubTitle = v6
        v6 = a1.props.renderInfoContent
            and Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {CustomContent = a1.props.renderInfoContent()}
            )
            or nil
        v5.CustomContentComponentFrame = v6

        return createElement("Frame", v4, v5)
    end)
end

return v1