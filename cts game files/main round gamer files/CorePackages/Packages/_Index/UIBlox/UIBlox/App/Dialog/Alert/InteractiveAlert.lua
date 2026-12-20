-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Alert.InteractiveAlert
-- Decompile time: 8.66 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Alert = require(Parent_4.Alert)
local AlertType = require(Parent_4.Enum.AlertType)
local FitFrameOnAxis = (require(Parent_3.FitFrame)).FitFrameOnAxis
local u23 = 272
local u24 = 400
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local GetTextHeight = require(Parent_2.Core.Text.GetTextHeight)
local GetFontFromFontStyle = require(Parent_2.Core.Text.GetFontFromFontStyle)
local withStyle = require(Parent_2.Core.Style.withStyle)
local ButtonStack = require(Parent.Button.ButtonStack)
local v1 = Roact.PureComponent:extend("InteractiveAlert")
v1.validateProps = t.strictInterface({
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    screenSize = t.Vector2,
    onMounted = t.optional(t.callback),
    onAbsoluteSizeChanged = t.optional(t.callback),
    title = t.string,
    titleIcon = t.optional(t.union(t.table, t.string)),
    titleContent = t.optional(t.callback),
    bodyText = t.optional(t.string),
    richText = t.optional(t.boolean),
    middleContent = t.optional(t.callback),
    buttonStackInfo = ButtonStack.validateProps,
    footerText = t.optional(t.string),
    footerContent = t.optional(t.callback),
    onCloseClicked = t.optional(t.callback),
    bottomMargin = t.optional(t.number),
    defaultChildRef = t.optional(t.union(t.table, t.callback)),
    isMiddleContentFocusable = t.optional(t.boolean),
    isFooterContentFocusable = t.optional(t.boolean),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
v1.defaultProps = {bottomMargin = 24}

function v1.render(a1)
    -- Line: 85
    -- upvalues: withStyle (val), u23 (ref), u24 (ref), GetFontFromFontStyle (val), Roact (val), FitFrameOnAxis (val)
    -- upvalues: ImageSetComponent (val), GetTextHeight (val), GenericTextLabel (val), Alert (val), AlertType (val)
    return withStyle(function(a1_2)
        -- Line: 86
        -- upvalues: u23 (upval), u24 (upval), GetFontFromFontStyle (upval), a1 (val), Roact (upval)
        -- upvalues: FitFrameOnAxis (upval), ImageSetComponent (upval), GetTextHeight (upval), GenericTextLabel (upval)
        -- upvalues: Alert (upval), AlertType (upval)
        local u96
        u23 = a1_2.Tokens.Size.Size_400 * 17
        u24 = a1_2.Tokens.Size.Size_1000 * 10
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local v1 = GetFontFromFontStyle(Font.Body)
        local u17 = Font.BaseSize * Font.Body.RelativeSize
        local titleContent = a1.props.titleContent

        if a1.props.titleIcon then
            function titleContent()
                -- Line: 97
                -- upvalues: Roact (upval), FitFrameOnAxis (upval), ImageSetComponent (upval), a1 (upval), Theme (val)
                return Roact.createElement(
                    FitFrameOnAxis,
                    {
                        BackgroundTransparency = 1,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        margin = {top = 12, bottom = 0, left = 0, right = 0},
                        minimumSize = UDim2.new(1, 0, 0, 0),
                    },
                    {
                        Icon = Roact.createElement(
                            ImageSetComponent.Label,
                            {
                                BackgroundTransparency = 1,
                                Image = a1.props.titleIcon,
                                ImageColor3 = Theme.IconEmphasis.Color,
                                ImageTransparency = Theme.IconEmphasis.Transparency,
                                Size = UDim2.new(0, 48, 0, 48),
                            }
                        ),
                    }
                )
            end
        end

        local v2 = math.clamp(a1.props.screenSize.X - 48, u23, u24) - 48
        local footerContent = a1.props.footerContent

        if a1.props.footerText then
            local u63
            local u45 = Font.BaseSize * Font.Footer.RelativeSize

            if not a1.props.footerText then
                u63 = 0
            else
                u63 = GetTextHeight(a1.props.footerText, GetFontFromFontStyle(Font.Footer), Font.BaseSize * Font.Footer.RelativeSize, v2, 100)

                if not u63 then
                    u63 = 0
                end
            end

            function footerContent()
                -- Line: 136
                -- upvalues: Roact (upval), GenericTextLabel (upval), Theme (val), Font (val), a1 (upval), u45 (val)
                -- upvalues: u63 (val)
                return Roact.createElement(
                    GenericTextLabel,
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 4,
                        colorStyle = Theme.TextDefault,
                        fontStyle = Font.Footer,
                        Text = a1.props.footerText,
                        TextSize = u45,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        Size = UDim2.new(1, 0, 0, u63),
                    }
                )
            end
        end

        if not a1.props.bodyText then
            u96 = 0
        else
            u96 = GetTextHeight(a1.props.bodyText, v1, u17, v2, 200)

            if not u96 then
                u96 = 0
            end
        end

        local middleContent = a1.props.middleContent

        if a1.props.bodyText then
            function middleContent()
                -- Line: 156
                -- upvalues: Roact (upval), FitFrameOnAxis (upval), GenericTextLabel (upval), Theme (val), Font (val)
                -- upvalues: a1 (upval), u17 (val), u96 (val)
                local createElement = Roact.createElement
                local v1 = FitFrameOnAxis
                local v2 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    contentPadding = UDim.new(0, 12),
                    minimumSize = UDim2.new(1, 0, 0, 0),
                }
                local v3 = {
                    BodyText = Roact.createElement(
                        GenericTextLabel,
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            colorStyle = Theme.TextDefault,
                            fontStyle = Font.Body,
                            Text = a1.props.bodyText,
                            RichText = a1.props.richText,
                            TextSize = u17,
                            TextXAlignment = Enum.TextXAlignment.Center,
                            Size = UDim2.new(1, 0, 0, u96),
                        }
                    ),
                }
                local middleContent = a1.props.middleContent
                    and Roact.createElement(
                        FitFrameOnAxis,
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            minimumSize = UDim2.new(1, 0, 0, 0),
                        },
                        {Content = a1.props.middleContent()}
                    )
                v3.CustomContent = middleContent

                return createElement(v1, v2, v3)
            end
        end

        return Roact.createElement(
            Alert,
            {
                anchorPoint = a1.props.anchorPoint,
                alertType = AlertType.Interactive,
                margin = {top = 0, left = 24, right = 24, bottom = a1.props.bottomMargin},
                maxWidth = u24,
                minWidth = u23,
                buttonStackInfo = a1.props.buttonStackInfo,
                middleContent = middleContent,
                isMiddleContentFocusable = a1.props.isMiddleContentFocusable,
                onMounted = a1.props.onMounted,
                onAbsoluteSizeChanged = a1.props.onAbsoluteSizeChanged,
                position = a1.props.position,
                screenSize = a1.props.screenSize,
                title = a1.props.title,
                titleContent = titleContent,
                footerContent = footerContent,
                isFooterContentFocusable = a1.props.isFooterContentFocusable,
                onCloseClicked = a1.props.onCloseClicked,
                defaultChildRef = a1.props.defaultChildRef,
                isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled,
            }
        )
    end)
end

return v1