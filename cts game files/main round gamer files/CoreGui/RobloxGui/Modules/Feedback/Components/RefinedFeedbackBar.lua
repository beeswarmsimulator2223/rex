-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Components.RefinedFeedbackBar
-- Decompile time: 8.67 ms

local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local Parent_2 = script.Parent.Parent
local ShowHelpModalThunk = require(Parent_2.Thunks.ShowHelpModalThunk)
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization
local FeedbackBarHint = require(script.Parent.FeedbackBarHint)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local Cryo = require(CorePackages.Packages.Cryo)
local withStyle = UIBlox.Core.Style.withStyle
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local u67 = Roact.PureComponent:extend("RefinedFeedbackBar")

local function GetTextSize(...) -- Line: 41; upvalues: TextService (val)
    return (TextService:GetTextSize(...)) + Vector2.new(2, 2)
end

u67.validateProps = t.strictInterface({leftHint = t.strictInterface({text = t.string})})

function u67.init(a1) -- Line: 55; upvalues: ExperienceStateCaptureService (val)
    a1.state = {barWidth = 0}

    function a1.onExitFeedbackMode() -- Line: 63; upvalues: ExperienceStateCaptureService (upval)
        ExperienceStateCaptureService:ToggleCaptureMode()
    end

    function a1.openHelpModal() -- Line: 67; upvalues: a1 (val)
        a1.props.showHelpModal(true)
    end
end

function u67.calculateHintRatios(a1) -- Line: 73; upvalues: Cryo (val), GetTextSize (val)
    local v1 = 84
    local v2 = ""
    local v3 = {}
    local v4 = 0
    local v5 = Cryo.List.join(
        {a1},
        {}
    )

    for i, v in ipairs(v5) do
        v3[v.text] = GetTextSize(v.text, 17, 2, Vector2.new(10000, 10000)).X
        v4 = v4 + v3[v.text]
        v1 = v1 + 36 + 8
        v2 = v2 .. v.text
    end

    for k, i2 in pairs(v3) do
        v3[k] = i2 / v4
    end

    v1 = v1 + math.max(#v5 - 2, 0) * 40

    return v3, v1, v2
end

function u67.getDerivedStateFromProps(a1) -- Line: 105; upvalues: u67 (val)
    local v1, v2, v3 = u67.calculateHintRatios(a1.leftHint)
    return {hintRatios = v1, requiredSpace = v2, hintStringsConcat = v3}
end

function u67.calculateHintSize(a1, a2, a3) -- Line: 116; upvalues: GetTextSize (val)
    local v1 = a2 - a1.state.requiredSpace
    local v2 = a3.Header2.RelativeSize * a3.BaseSize
    local v3 = a3.Header2.RelativeMinSize * a3.BaseSize
    local X = GetTextSize(a1.state.hintStringsConcat, v3, a3.Header2.Font, Vector2.new(10000, 10000)).X

    if X <= v1 then
        local X_2 = GetTextSize(a1.state.hintStringsConcat, v2, a3.Header2.Font, Vector2.new(10000, 10000)).X
        local v4 = (v2 - v3) / (X_2 - X)
        local v5 = v2 - v4 * X_2

        return nil, (math.clamp(v1 * v4 + v5, v3, v2))
    end

    local v6 = {}

    for k, v in pairs(a1.state.hintRatios) do
        v6[k] = v * v1
    end

    return v6
end

function u67.render(a1)
    -- Line: 155
    -- upvalues: withStyle (val), Roact (val), FeedbackBarHint (val), withLocalization (val), ButtonStack (val)
    -- upvalues: ButtonType (val)
    return withStyle(function(a1_2)
        -- Line: 156
        -- upvalues: Roact (upval), FeedbackBarHint (upval), a1 (val), withLocalization (upval), ButtonStack (upval)
        -- upvalues: ButtonType (upval)
        local Theme = a1_2.Theme

        local function makeHint(a1) -- Line: 158; upvalues: Roact (upval), FeedbackBarHint (upval)
            return Roact.createElement(FeedbackBarHint, a1)
        end

        local createElement = Roact.createElement
        local v1 = {
            BorderSizePixel = 0,
            BackgroundTransparency = Theme.BackgroundUIContrast.Transparency,
            BackgroundColor3 = Theme.BackgroundUIContrast.Color,
            Size = UDim2.new(1, 0, 0, 72),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
        }

        v1[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 169; upvalues: a1 (upval)
            a1:setState({barWidth = a1_2.AbsoluteSize.X})
        end

        v1[Roact.Event.AncestryChanged] = function(a1_2) -- Line: 174; upvalues: a1 (upval)
            a1:setState({barWidth = a1_2.AbsoluteSize.X})
        end

        return createElement(
            "Frame",
            v1,
            {
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24)}
                ),
                LeftFrame = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.fromScale(0.5, 1)},
                    {
                        Roact.createElement(
                            "UIListLayout",
                            {
                                key = "Layout",
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                Padding = UDim.new(0, 40),
                            }
                        ),
                        makeHint(a1.props.leftHint),
                    }
                ),
                RightFrame = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0.35, 1),
                        Position = UDim2.fromScale(1, 0),
                        AnchorPoint = Vector2.new(1, 0),
                    },
                    {
                        Layout = Roact.createElement(
                            "UIListLayout",
                            {
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                Padding = UDim.new(0, 40),
                            }
                        ),
                        Buttons = withLocalization({
                            helpButtonText = "CoreScripts.Feedback.FeedbackBar.HelpButton",
                            exitFeedbackButtonText = "CoreScripts.Feedback.FeedbackBar.ExitFeedbackButton",
                        })(function(a1_2)
                            -- Line: 217
                            -- upvalues: Roact (upval), ButtonStack (upval), ButtonType (upval), a1 (upval)
                            return Roact.createElement(
                                ButtonStack,
                                {
                                    buttonHeight = 50,
                                    buttons = {
                                        {
                                            buttonType = ButtonType.Secondary,
                                            props = {
                                                onActivated = a1.openHelpModal,
                                                text = a1_2.helpButtonText,
                                            },
                                        },
                                        {
                                            buttonType = ButtonType.PrimarySystem,
                                            props = {
                                                isDisabled = false,
                                                onActivated = a1.onExitFeedbackMode,
                                                text = a1_2.exitFeedbackButtonText,
                                            },
                                        },
                                    },
                                    forcedFillDirection = Enum.FillDirection.Horizontal,
                                }
                            )
                        end),
                    }
                ),
            }
        )
    end)
end

return RoactRodux.connect(
    function() -- Line: 245
        return {}
    end,
    function(a1) -- Line: 247; upvalues: ShowHelpModalThunk (val)
        return {
            showHelpModal = function(a1_2) -- Line: 249; upvalues: a1 (val), ShowHelpModalThunk (upval)
                a1(ShowHelpModalThunk(a1_2))
            end,
        }
    end
)(u67)