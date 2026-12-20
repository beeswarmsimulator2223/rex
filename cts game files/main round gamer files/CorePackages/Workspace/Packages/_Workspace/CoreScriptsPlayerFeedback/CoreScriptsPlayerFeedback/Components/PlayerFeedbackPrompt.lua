-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.PlayerFeedbackPrompt
-- Decompile time: 23.57 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local MouseIconOverrideService = (require(Parent.CoreScriptsCommon)).MouseIconOverrideService
local constants = require(CoreScriptsPlayerFeedback.constants)
local useEscapeDismiss = require(CoreScriptsPlayerFeedback.Hooks.useEscapeDismiss)
local useScreenSize = require(Parent.CoreScriptsRoactCommon).useScreenSize
local useLastInputMethod = require(Parent.FocusNavigationUtils).useLastInputMethod
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local TelemetryService = game:GetService("TelemetryService")
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local u73 = Images["component_assets/circle_21"]

return (React.memo(function(a1)
    -- Line: 44
    -- upvalues: useScreenSize (val), useStyle (val), useLastInputMethod (val), React (val), useLocalization (val)
    -- upvalues: GuiService (val), constants (val), MouseIconOverrideService (val), TelemetryService (val)
    -- upvalues: useEscapeDismiss (val), ContextActionService (val), normalizeFontFace (val), ImageSetLabel (val)
    -- upvalues: u73 (val), ButtonType (val), InteractiveAlert (val)
    -- types: a1: table
    local Submitting
    local u2 = useScreenSize()
    local u4 = useStyle()
    local u6 = useLastInputMethod()
    local u10, u11 = React.useState(false)
    local v1 = {u10, u6}

    React.useEffect(
        function() -- Line: 50; upvalues: u10 (val), u6 (val), u11 (val)
            if not u10 then
                if u6 == "Keyboard" or u6 == "Gamepad" then
                    u11(true)
                end
            end
        end,
        v1
    )

    local u21 = useLocalization({
        Title = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Title",
        Submit = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Submit",
        Submitting = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Submitting",
        Placeholder = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Placeholder",
        Intro = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Intro",
        Footer = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Footer",
    })
    local u25, u26 = React.useState("")
    local u30, u31 = React.useState(false)
    local u35 = React.useRef(nil)
    local v2 = {u10}

    React.useEffect(
        function() -- Line: 69; upvalues: u10 (val), u35 (val), GuiService (upval)
            if not u10 then
                return
            end

            local current = u35.current

            if current then
                pcall(function() -- Line: 76; upvalues: GuiService (upval), current (val)
                    GuiService:Select(current)
                end)
            end
        end,
        v2
    )

    local MIN_FEEDBACK_LENGTH = constants.MIN_FEEDBACK_LENGTH
    local MAX_FEEDBACK_LENGTH = constants.MAX_FEEDBACK_LENGTH
    local DELAYED_INPUT_ANIM_SEC = constants.DELAYED_INPUT_ANIM_SEC

    React.useEffect(
        function() -- Line: 86; upvalues: MouseIconOverrideService (upval)
            MouseIconOverrideService.push("PlayerFeedbackPromptOverride", Enum.OverrideMouseIconBehavior.ForceShow)
            return function() -- Line: 88; upvalues: MouseIconOverrideService (upval)
                MouseIconOverrideService.pop("PlayerFeedbackPromptOverride")
            end
        end,
        {}
    )

    local v3 = {u25}
    local u58 = React.useCallback(
        function()
            -- Line: 93
            -- upvalues: u25 (val), MIN_FEEDBACK_LENGTH (val), MAX_FEEDBACK_LENGTH (val), u31 (val)
            -- upvalues: TelemetryService (upval), a1 (val)
            if #u25 < MIN_FEEDBACK_LENGTH or MAX_FEEDBACK_LENGTH < #u25 then
                return
            end

            u31(true)

            pcall(function() -- Line: 101; upvalues: TelemetryService (upval)
                TelemetryService:LogCounter(
                    {eventName = "FeedbackPrompt_Submitted", backends = {"RobloxTelemetryCounter"}},
                    {customFields = {}},
                    1
                )
            end)

            pcall(function() -- Line: 108; upvalues: u25 (upval)
                local SocialService = game:GetService("SocialService")

                if SocialService.SignalFeedbackSubmissionCompleted then
                    SocialService:SignalFeedbackSubmissionCompleted(u25)
                end
            end)

            a1.closePrompt()
        end,
        v3
    )
    local v4 = React.useCallback(
        function() -- Line: 117; upvalues: TelemetryService (upval), a1 (val)
            pcall(function() -- Line: 118; upvalues: TelemetryService (upval)
                TelemetryService:LogCounter(
                    {eventName = "FeedbackPrompt_Cancelled", backends = {"RobloxTelemetryCounter"}},
                    {customFields = {}},
                    1
                )
            end)

            pcall(function() -- Line: 125
                local SocialService = game:GetService("SocialService")

                if SocialService.SignalFeedbackSubmissionPermissionDenied then
                    SocialService:SignalFeedbackSubmissionPermissionDenied()
                end
            end)

            a1.closePrompt()
        end,
        {}
    )

    useEscapeDismiss("FeedbackPromptCancel", v4)

    local v5 = {u58, v4}
    React.useEffect(
        function() -- Line: 136; upvalues: ContextActionService (upval), GuiService (upval), u58 (val)
            local v1 = ContextActionService
            local Value = Enum.ContextActionPriority.Low.Value
            local CharacterForward = Enum.PlayerActions.CharacterForward
            local CharacterBackward = Enum.PlayerActions.CharacterBackward
            local CharacterLeft = Enum.PlayerActions.CharacterLeft
            local CharacterRight = Enum.PlayerActions.CharacterRight
            local CharacterJump = Enum.PlayerActions.CharacterJump

            v1:BindCoreActionAtPriority(
                "FeedbackPromptDisableGameControls",
                function(a1, a2, a3) -- Line: 139
                    if a3 and a3.KeyCode == Enum.KeyCode.Escape then
                        return Enum.ContextActionResult.Pass
                    end

                    return Enum.ContextActionResult.Sink
                end,
                false,
                Value,
                CharacterForward,
                CharacterBackward,
                CharacterLeft,
                CharacterRight,
                CharacterJump
            )

            v1 = ContextActionService
            local ButtonA = Enum.KeyCode.ButtonA
            local Return = Enum.KeyCode.Return

            v1:BindCoreAction(
                "FeedbackPromptSubmit",
                function(a1, a2) -- Line: 154; upvalues: GuiService (upval), u58 (upval)
                    if a2 ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass
                    end

                    local SelectedCoreObject = GuiService.SelectedCoreObject

                    if SelectedCoreObject and SelectedCoreObject:IsA("TextBox") then
                        return Enum.ContextActionResult.Pass
                    end

                    u58()

                    return Enum.ContextActionResult.Sink
                end,
                false,
                ButtonA,
                Return
            )

            return function() -- Line: 166; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("FeedbackPromptDisableGameControls")
                ContextActionService:UnbindCoreAction("FeedbackPromptSubmit")
            end
        end,
        v5
    )

    React.useEffect(
        function() -- Line: 172; upvalues: u35 (val), GuiService (upval)
            local function trySelect() -- Line: 173; upvalues: u35 (upval), GuiService (upval)
                local current = u35.current

                if current then
                    pcall(function() -- Line: 176; upvalues: GuiService (upval), current (val)
                        GuiService:Select(current)
                    end)
                end
            end

            task.delay(0.05, trySelect)
            task.delay(0.1, trySelect)
            task.delay(0.15000000000000002, trySelect)
            task.delay(0.2, trySelect)
            task.delay(0.25, trySelect)

            local u29 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                -- Line: 184
                -- upvalues: GuiService (upval), u35 (upval)
                local SelectedCoreObject = GuiService.SelectedCoreObject

                if SelectedCoreObject == nil or SelectedCoreObject and not SelectedCoreObject.Parent then
                    local current = u35.current

                    if current then
                        pcall(function() -- Line: 176; upvalues: GuiService (upval), current (val)
                            GuiService:Select(current)
                        end)
                    end
                end
            end)

            return function() -- Line: 190; upvalues: u29 (val)
                u29:Disconnect()
            end
        end,
        {}
    )

    local Title = u21.Title

    if not u30 then
        Submitting = u21.Submit
    else
        Submitting = u21.Submitting

        if not Submitting then
            Submitting = u21.Submit
        end
    end

    local Placeholder = u21.Placeholder
    local u96 = false

    if MIN_FEEDBACK_LENGTH <= #u25 then
        u96 = #u25 <= MAX_FEEDBACK_LENGTH
    end

    local u104 = React.useCallback(
        function(a1) -- Line: 201; upvalues: u26 (val); types: a1: userdata
            u26(a1.Text)
        end,
        {}
    )
    local v6 = {u4, u25, u104}
    local v7 = React.useCallback(
        function()
            -- Line: 206
            -- upvalues: u4 (val), u2 (val), constants (upval), React (upval), u21 (val), normalizeFontFace (upval)
            -- upvalues: ImageSetLabel (upval), u73 (upval), u25 (val), Placeholder (val), u35 (val), u104 (val)
            local v1 = math.floor(u4.Font.Body.RelativeSize * u4.Font.BaseSize)
            local v2 = math.clamp(u2.Y - 320, constants.MIN_TEXTBOX_HEIGHT, constants.MAX_TEXTBOX_HEIGHT)
            local v3 = math.max(constants.MIN_TEXTBOX_HEIGHT, (math.min(constants.MAX_TEXTBOX_HEIGHT, v2)))

            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Selectable = false,
                    Size = UDim2.new(1, 0, 0, v3 + 16 + 24),
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 16),
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        }
                    ),
                    Intro = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            LayoutOrder = 0,
                            Selectable = false,
                            Text = u21.Intro,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Top,
                            TextColor3 = u4.Theme.TextEmphasis.Color,
                            TextTransparency = u4.Theme.TextEmphasis.Transparency,
                            FontFace = normalizeFontFace(u4.Tokens.Typography.BodyLarge.Font),
                            TextSize = v1,
                            Size = UDim2.new(1, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        }
                    ),
                    TextBoxFrame = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Selectable = false,
                            Size = UDim2.new(1, 0, 0, v3),
                        },
                        {
                            InputBg = React.createElement(
                                ImageSetLabel,
                                {
                                    BackgroundTransparency = 1,
                                    Selectable = false,
                                    Size = UDim2.new(1, 0, 1, 0),
                                    Image = u73,
                                    ImageTransparency = u4.Theme.UIMuted.Transparency,
                                    ImageColor3 = u4.Theme.UIMuted.Color,
                                    ScaleType = Enum.ScaleType.Slice,
                                    SliceCenter = Rect.new(8, 8, 9, 9),
                                },
                                {
                                    Padding = React.createElement(
                                        "UIPadding",
                                        {
                                            PaddingTop = UDim.new(0, 12),
                                            PaddingBottom = UDim.new(0, 12),
                                            PaddingLeft = UDim.new(0, 12),
                                            PaddingRight = UDim.new(0, 12),
                                        }
                                    ),
                                    TextBox = React.createElement(
                                        "TextBox",
                                        {
                                            Size = UDim2.new(1, 0, 1, 0),
                                            BackgroundTransparency = 1,
                                            Text = u25,
                                            PlaceholderText = Placeholder,
                                            TextWrapped = true,
                                            TextXAlignment = Enum.TextXAlignment.Left,
                                            TextYAlignment = Enum.TextYAlignment.Top,
                                            TextColor3 = u4.Theme.TextEmphasis.Color,
                                            TextTransparency = u4.Theme.TextEmphasis.Transparency,
                                            PlaceholderColor3 = u4.Theme.TextMuted.Color,
                                            FontFace = normalizeFontFace(u4.Tokens.Typography.BodyLarge.Font),
                                            TextSize = v1,
                                            ClearTextOnFocus = false,
                                            MultiLine = true,
                                            OverlayNativeInput = true,
                                            ref = u35,
                                            [React.Change.Text] = u104,
                                            [React.Tag] = "data-testid=feedbackTextBox",
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            )
        end,
        v6
    )
    local useMemo = React.useMemo
    local v8 = {u58, Submitting, a1.enableInputDelayed, u96, u30}
    local v9 = useMemo(
        function()
            -- Line: 290
            -- upvalues: ButtonType (upval), u58 (val), Submitting (val), a1 (val), DELAYED_INPUT_ANIM_SEC (val)
            -- upvalues: u96 (val), u30 (val)
            return {
                buttons = {
                    {
                        buttonType = ButtonType.PrimaryContextual,
                        props = {
                            onActivated = u58,
                            text = Submitting,
                            isDelayedInput = a1.enableInputDelayed,
                            enableInputDelayed = a1.enableInputDelayed,
                            delayInputSeconds = DELAYED_INPUT_ANIM_SEC,
                            isDisabled = not u96,
                            isLoading = u30,
                        },
                    },
                },
            }
        end,
        v8
    )
    local Footer = u21.Footer

    return React.createElement(
        InteractiveAlert,
        {
            isMiddleContentFocusable = true,
            title = Title,
            onCloseClicked = v4,
            buttonStackInfo = v9,
            middleContent = v7,
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = u2,
            defaultChildRef = if not u10 then nil else u35,
            isRoactGamepadEnabled = u10,
            footerContent = React.useCallback(
                function() -- Line: 311; upvalues: Footer (val), React (upval), u4 (val), normalizeFontFace (upval)
                    local v1 = Footer

                    if type(v1) == "string" and string.find(v1, "Roblox Terms of Use", 1, true) then
                        v1 = string.gsub(v1, "Roblox Terms of Use", "<u>Roblox Terms of Use</u>", 1)
                    end

                    return React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        },
                        {
                            Pad = React.createElement(
                                "UIPadding",
                                {PaddingTop = UDim.new(0, 12)}
                            ),
                            Note = React.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    RichText = true,
                                    TextWrapped = true,
                                    LayoutOrder = 1,
                                    Selectable = false,
                                    Text = v1,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    TextYAlignment = Enum.TextYAlignment.Top,
                                    TextSize = math.floor(u4.Font.CaptionHeader.RelativeSize * u4.Font.BaseSize),
                                    FontFace = normalizeFontFace(u4.Tokens.Typography.CaptionLarge.Font),
                                    TextColor3 = u4.Theme.TextMuted.Color,
                                    TextTransparency = u4.Theme.TextMuted.Transparency,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            ),
                        }
                    )
                end,
                {u4, Footer}
            ),
        }
    )
end))