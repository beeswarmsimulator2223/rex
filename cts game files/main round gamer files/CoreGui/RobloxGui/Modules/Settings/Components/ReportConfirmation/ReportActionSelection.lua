-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.ReportConfirmation.ReportActionSelection
-- Decompile time: 8.18 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local TextButton = UIBlox.App.Button.TextButton
local CheckboxRow = require(script.Parent.CheckboxRow)
local v1 = Roact.PureComponent:extend("ReportActionSelection")

local function v2() -- Line: 27
end

v1.defaultProps = {
    titleText = "Thanks for your report!",
    subtitleText = "We've received your report and will take action soon if needed. Your feedback helps keep our community safe.",
    instructionText = "Other steps you can take:",
    muteText = "Mute {DISPLAYNAME}(@username)",
    blockText = "Block {DISPLAYNAME}(@username)",
    doneText = "Done",
    showVoiceMuting = true,
    isVoiceMuted = false,
    isBlocked = false,
    ZIndex = 1,
    uiScale = 1.3,
    onMuteCheckboxActivated = v2,
    onBlockCheckboxActivated = v2,
    onDoneActivated = v2,
}
v1.validateProps = t.interface({
    titleText = t.string,
    subtitleText = t.string,
    instructionText = t.string,
    muteText = t.string,
    blockText = t.string,
    doneText = t.string,
    showVoiceMuting = t.boolean,
    isVoiceMuted = t.optional(t.boolean),
    isBlocked = t.optional(t.boolean),
    onMuteCheckboxActivated = t.optional(t.callback),
    onBlockCheckboxActivated = t.optional(t.callback),
    onDoneActivated = t.callback,
    ZIndex = t.number,
})

function v1.init(a1) -- Line: 62
    function a1.onMuteCheckboxActivated(a1_2) -- Line: 63; upvalues: a1 (val)
        a1:setState({isVoiceMuted = a1_2})
        a1.props.onMuteCheckboxActivated(a1_2)
    end

    function a1.onBlockCheckboxActivated(a1_2) -- Line: 71; upvalues: a1 (val)
        a1:setState({isBlocked = a1_2})
        a1.props.onBlockCheckboxActivated(a1_2)
    end

    function a1.onDoneActivated() -- Line: 79; upvalues: a1 (val)
        a1.props.onDoneActivated(a1.state.isBlocked, a1.state.isVoiceMuted)
    end

    a1:setState({isVoiceMuted = a1.props.isVoiceMuted, isBlocked = a1.props.isBlocked})
end

function v1.render(a1)
    -- Line: 89
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), normalizeFontFace (val), CheckboxRow (val)
    -- upvalues: TextButton (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 90
            return {
                Tokens = a1,
                Theme = {
                    Divider = {
                        Color = a1.Color.Stroke.Emphasis.Color3,
                        Transparency = a1.Color.Stroke.Emphasis.Transparency,
                    },
                    SystemPrimaryContent = {
                        Color = a1.Color.ActionSubEmphasis.Foreground.Color3,
                        Transparency = a1.Color.ActionSubEmphasis.Foreground.Transparency,
                    },
                    TextDefault = {
                        Color = a1.Color.Content.Default.Color3,
                        Transparency = a1.Color.Content.Default.Transparency,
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
            -- Line: 123
            -- upvalues: Roact (upval), a1 (val), normalizeFontFace (upval), CheckboxRow (upval), TextButton (upval)
            local BaseSize = a1_2.Font.BaseSize
            local createElement = Roact.createElement
            local v1 = {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                ZIndex = a1.props.ZIndex,
            }
            local v2 = {
                uiScale = Roact.createElement(
                    "UIScale",
                    {Scale = a1.props.uiScale}
                ),
            }
            v2.layout = Roact.createElement(
                "UIListLayout",
                {
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, 22),
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            )
            v2.title = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Text = a1.props.titleText,
                    TextColor3 = a1_2.Theme.TextEmphasis.Color,
                    TextTransparency = a1_2.Theme.TextEmphasis.Transparency,
                    TextSize = a1_2.Font.Header1.RelativeSize * BaseSize,
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.HeadingSmall.Font),
                    AutomaticSize = Enum.AutomaticSize.XY,
                }
            )
            v2.subtitle = Roact.createElement(
                "TextLabel",
                {
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(612, 0),
                    Text = a1.props.subtitleText,
                    TextColor3 = a1_2.Theme.TextEmphasis.Color,
                    TextTransparency = a1_2.Theme.TextEmphasis.Transparency,
                    TextSize = a1_2.Font.CaptionHeader.RelativeSize * BaseSize,
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.CaptionLarge.Font),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
            )
            local createElement_6 = Roact.createElement
            local v3 = {
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.fromOffset(584, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            }
            local v4 = {
                layout = Roact.createElement(
                    "UIListLayout",
                    {
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        Padding = UDim.new(0, 18),
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
            }
            local createElement_8 = Roact.createElement
            local v5 = {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0),
                Text = a1.props.instructionText,
                TextColor3 = a1_2.Theme.TextDefault.Color,
                TextTransparency = a1_2.Theme.TextDefault.Transparency,
                TextSize = a1_2.Font.CaptionHeader.RelativeSize * BaseSize,
                FontFace = normalizeFontFace(a1_2.Tokens.Typography.CaptionLarge.Font),
                TextXAlignment = Enum.TextXAlignment.Left,
                AutomaticSize = Enum.AutomaticSize.Y,
            }
            v4.instruction = createElement_8("TextLabel", v5)
            local showVoiceMuting = a1.props.showVoiceMuting

            if showVoiceMuting then
                local createElement_9 = Roact.createElement
                v5 = {
                    height = 28,
                    image = "icons/controls/microphone",
                    LayoutOrder = 2,
                    descriptionText = a1.props.muteText,
                    actionDisabled = a1.state.isBlocked,
                }
                local isBlocked = a1.state.isBlocked or a1.state.isVoiceMuted
                v5.checkboxSelected = isBlocked
                v5.onCheckboxActivated = a1.onMuteCheckboxActivated
                showVoiceMuting = createElement_9(CheckboxRow, v5)
            end

            v4.muteCheckbox = showVoiceMuting
            local showVoiceMuting_2 = a1.props.showVoiceMuting
                and Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        LayoutOrder = 3,
                        Size = UDim2.new(1, 0, 0, 1),
                        BackgroundColor3 = a1_2.Theme.Divider.Color,
                        BackgroundTransparency = a1_2.Theme.Divider.Transparency,
                    }
                )
            v4.div = showVoiceMuting_2
            v4.blockCheckbox = Roact.createElement(
                CheckboxRow,
                {
                    height = 28,
                    image = "icons/actions/block",
                    LayoutOrder = 4,
                    descriptionText = a1.props.blockText,
                    checkboxSelected = a1.state.isBlocked,
                    onCheckboxActivated = a1.onBlockCheckboxActivated,
                }
            )
            v4.doneContainer = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    LayoutOrder = 5,
                    BackgroundColor3 = a1_2.Theme.SystemPrimaryContent.Color,
                    BackgroundTransparency = a1_2.Theme.SystemPrimaryContent.Transparency,
                    Size = UDim2.new(1, 0, 0, 44),
                },
                {
                    uiCorner = Roact.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 4)}
                    ),
                    doneButton = Roact.createElement(
                        TextButton,
                        {
                            size = UDim2.fromScale(1, 1),
                            text = a1.props.doneText,
                            onActivated = a1.onDoneActivated,
                        }
                    ),
                }
            )
            v2.actions = createElement_6("Frame", v3, v4)

            return createElement("Frame", v1, v2)
        end
    )
end

return v1