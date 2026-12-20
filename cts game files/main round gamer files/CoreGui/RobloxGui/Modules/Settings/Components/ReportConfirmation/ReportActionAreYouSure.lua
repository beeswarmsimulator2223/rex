-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.ReportConfirmation.ReportActionAreYouSure
-- Decompile time: 6.93 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local TextButton = UIBlox.App.Button.TextButton
local v1 = Roact.PureComponent:extend("ReportActionSelection")

local function v2() -- Line: 24
end

v1.defaultProps = {
    isMuted = true,
    isBlocked = true,
    ZIndex = 1,
    uiScale = 1.3,
    onCancelActivated = v2,
    onConfirmActivated = v2,
}
v1.validateProps = t.strictInterface({
    mutedTitleText = t.string,
    blockedTitleText = t.string,
    mutedAndBlockedTitleText = t.string,
    mutedSubtitleText = t.string,
    blockedSubtitleText = t.string,
    mutedAndBlockedSubtitleText = t.string,
    cancelText = t.string,
    confirmText = t.string,
    isMuted = t.boolean,
    isBlocked = t.boolean,
    onCancelActivated = t.callback,
    onConfirmActivated = t.callback,
    ZIndex = t.optional(t.number),
    uiScale = t.optional(t.number),
})

function v1.init(a1) -- Line: 52
    function a1.onCancelActivated() -- Line: 53; upvalues: a1 (val)
        a1.props.onCancelActivated()
    end

    function a1.onConfirmActivated() -- Line: 57; upvalues: a1 (val)
        a1.props.onConfirmActivated()
    end

    local mutedAndBlockedTitleText = nil
    local mutedAndBlockedSubtitleText = nil

    if not a1.props.isMuted then
        if a1.props.isMuted then
            mutedAndBlockedTitleText = a1.props.mutedTitleText
            mutedAndBlockedSubtitleText = a1.props.mutedSubtitleText
        elseif a1.props.isBlocked then
            mutedAndBlockedTitleText = a1.props.blockedTitleText
            mutedAndBlockedSubtitleText = a1.props.blockedSubtitleText
        end
    elseif a1.props.isBlocked then
        mutedAndBlockedTitleText = a1.props.mutedAndBlockedTitleText
        mutedAndBlockedSubtitleText = a1.props.mutedAndBlockedSubtitleText
    elseif a1.props.isMuted then
        mutedAndBlockedTitleText = a1.props.mutedTitleText
        mutedAndBlockedSubtitleText = a1.props.mutedSubtitleText
    elseif a1.props.isBlocked then
        mutedAndBlockedTitleText = a1.props.blockedTitleText
        mutedAndBlockedSubtitleText = a1.props.blockedSubtitleText
    end

    a1:setState({titleText = mutedAndBlockedTitleText, subtitleText = mutedAndBlockedSubtitleText})
end

function v1.render(a1)
    -- Line: 81
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), normalizeFontFace (val), TextButton (val), UIBlox (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 82
            return {
                Tokens = a1,
                Theme = {
                    SystemPrimaryContent = {
                        Color = a1.Color.ActionSubEmphasis.Foreground.Color3,
                        Transparency = a1.Color.ActionSubEmphasis.Foreground.Transparency,
                    },
                    TextEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                },
                Font = {
                    BaseSize = 1,
                    CaptionHeader = {
                        Font = a1.Typography.CaptionLarge.Font,
                        RelativeSize = a1.Typography.CaptionLarge.FontSize,
                    },
                    Header1 = {
                        Font = a1.Typography.HeadingSmall.Font,
                        RelativeSize = a1.Typography.HeadingSmall.FontSize,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 107
            -- upvalues: Roact (upval), a1 (val), normalizeFontFace (upval), TextButton (upval), UIBlox (upval)
            local BaseSize = a1_2.Font.BaseSize
            return Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    ZIndex = a1.props.ZIndex,
                },
                {
                    uiScale = Roact.createElement(
                        "UIScale",
                        {Scale = a1.props.uiScale}
                    ),
                    layout = Roact.createElement(
                        "UIListLayout",
                        {
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            Padding = UDim.new(0, 22),
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    title = Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Text = a1.state.titleText,
                            TextColor3 = a1_2.Theme.TextEmphasis.Color,
                            TextTransparency = a1_2.Theme.TextEmphasis.Transparency,
                            TextSize = a1_2.Font.Header1.RelativeSize * BaseSize,
                            FontFace = normalizeFontFace(a1_2.Tokens.Typography.HeadingSmall.Font),
                            AutomaticSize = Enum.AutomaticSize.XY,
                        }
                    ),
                    subtitle = Roact.createElement(
                        "TextLabel",
                        {
                            TextWrapped = true,
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            Size = UDim2.fromOffset(612, 0),
                            Text = a1.state.subtitleText,
                            TextColor3 = a1_2.Theme.TextEmphasis.Color,
                            TextTransparency = a1_2.Theme.TextEmphasis.Transparency,
                            TextSize = a1_2.Font.CaptionHeader.RelativeSize * BaseSize,
                            FontFace = normalizeFontFace(a1_2.Tokens.Typography.CaptionLarge.Font),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        }
                    ),
                    spacer = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 3,
                            Size = UDim2.fromOffset(0, 62),
                        }
                    ),
                    actions = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 4,
                            Size = UDim2.fromOffset(584, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        },
                        {
                            layout = Roact.createElement(
                                "UIListLayout",
                                {
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    Padding = UDim.new(0, 70),
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                }
                            ),
                            cancelContainer = Roact.createElement(
                                "Frame",
                                {
                                    BorderSizePixel = 0,
                                    LayoutOrder = 1,
                                    BackgroundColor3 = a1_2.Theme.SystemPrimaryContent.Color,
                                    BackgroundTransparency = a1_2.Theme.SystemPrimaryContent.Transparency,
                                    Size = UDim2.fromOffset(234, 44),
                                },
                                {
                                    uiCorner = Roact.createElement(
                                        "UICorner",
                                        {CornerRadius = UDim.new(0, 4)}
                                    ),
                                    cancelButton = Roact.createElement(
                                        TextButton,
                                        {
                                            size = UDim2.fromScale(1, 1),
                                            text = a1.props.cancelText,
                                            onActivated = a1.onCancelActivated,
                                        }
                                    ),
                                }
                            ),
                            confirmContainer = Roact.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 0,
                                    BorderSizePixel = 0,
                                    LayoutOrder = 2,
                                    BackgroundColor3 = UIBlox.App.Style.Colors.Blue,
                                    Size = UDim2.fromOffset(234, 44),
                                },
                                {
                                    uiCorner = Roact.createElement(
                                        "UICorner",
                                        {CornerRadius = UDim.new(0, 4)}
                                    ),
                                    confirmButton = Roact.createElement(
                                        TextButton,
                                        {
                                            size = UDim2.fromScale(1, 1),
                                            text = a1.props.confirmText,
                                            onActivated = a1.onConfirmActivated,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            )
        end
    )
end

return v1