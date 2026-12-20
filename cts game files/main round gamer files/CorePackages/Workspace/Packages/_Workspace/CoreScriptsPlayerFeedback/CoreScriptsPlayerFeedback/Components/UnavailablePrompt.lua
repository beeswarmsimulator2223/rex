-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.UnavailablePrompt
-- Decompile time: 10.45 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useScreenSize = require(Parent.CoreScriptsRoactCommon).useScreenSize
local useLastInputMethod = require(Parent.FocusNavigationUtils).useLastInputMethod
local GuiService = game:GetService("GuiService")
local useEscapeDismiss = require(CoreScriptsPlayerFeedback.Hooks.useEscapeDismiss)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization

return (React.memo(function(a1)
    -- Line: 30
    -- upvalues: useScreenSize (val), useStyle (val), React (val), useLastInputMethod (val), useLocalization (val)
    -- upvalues: normalizeFontFace (val), useEscapeDismiss (val), GuiService (val), ButtonType (val)
    -- upvalues: InteractiveAlert (val)
    -- types: a1: table
    local HeaderUnder13, HintUnder13
    local v1 = useScreenSize()
    local u4 = useStyle()
    local u8 = React.useRef(nil)
    local u10 = useLastInputMethod()
    local u14, u15 = React.useState(false)
    local v2 = {u14, u10}

    React.useEffect(
        function() -- Line: 38; upvalues: u14 (val), u10 (val), u15 (val)
            if not u14 then
                if u10 == "Keyboard" or u10 == "Gamepad" then
                    u15(true)
                end
            end
        end,
        v2
    )

    local u25 = useLocalization({
        Title = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Unavailable.Title",
        HeaderUnder13 = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Unavailable.Header.Under13",
        HintUnder13 = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Unavailable.Hint.Under13",
        HeaderRateLimited = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Unavailable.Header.RateLimited",
        HintRateLimited = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Unavailable.Hint.RateLimited",
        HeaderDefault = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Unavailable.Header.Default",
        HintDefault = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Unavailable.Hint.Default",
        OkayButton = "CoreScripts.FeedbackPrompt.FeedbackPrompt.Unavailable.OkayButton",
    })
    local Title = u25.Title

    if a1.reason == "Under13" then
        HeaderUnder13 = u25.HeaderUnder13
        HintUnder13 = u25.HintUnder13
    elseif a1.reason ~= "RateLimited" then
        HeaderUnder13 = u25.HeaderDefault
        HintUnder13 = u25.HintDefault
    else
        HeaderUnder13 = u25.HeaderRateLimited
        HintUnder13 = u25.HintRateLimited
    end

    local v3 = {u4, HeaderUnder13, HintUnder13}
    local v4 = React.useCallback(
        function()
            -- Line: 70
            -- upvalues: u4 (val), React (upval), HeaderUnder13 (ref), normalizeFontFace (upval), HintUnder13 (ref)
            local Body = u4.Font.Body
            local Header2 = u4.Font.Header2 or u4.Font.Body
            local BaseSize = u4.Font.BaseSize

            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 10),
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        }
                    ),
                    Header = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            LayoutOrder = 1,
                            Text = HeaderUnder13,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Top,
                            TextColor3 = u4.Theme.TextEmphasis.Color,
                            TextTransparency = u4.Theme.TextEmphasis.Transparency,
                            FontFace = normalizeFontFace(u4.Tokens.Typography.TitleLarge.Font),
                            TextSize = math.floor(Header2.RelativeSize * BaseSize),
                            Size = UDim2.new(1, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        }
                    ),
                    Hint = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            LayoutOrder = 2,
                            Text = HintUnder13,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Top,
                            TextColor3 = u4.Theme.TextMuted.Color,
                            TextTransparency = u4.Theme.TextMuted.Transparency,
                            FontFace = normalizeFontFace(u4.Tokens.Typography.BodyLarge.Font),
                            TextSize = math.floor(Body.RelativeSize * BaseSize),
                            Size = UDim2.new(1, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        }
                    ),
                }
            )
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.closePrompt}
    local u54 = useCallback_2(
        function() -- Line: 118; upvalues: a1 (val)
            a1.closePrompt()
        end,
        v5
    )

    useEscapeDismiss("UnavailablePromptCancel", u54)

    local v6 = {u14}
    local u66 = React.useCallback(
        function(a1) -- Line: 124; upvalues: u8 (val), u14 (val), GuiService (upval)
            u8.current = a1

            if u14 and a1 then
                pcall(function() -- Line: 127; upvalues: GuiService (upval), a1 (val)
                    GuiService:Select(a1)
                end)
            end
        end,
        v6
    )
    local v7 = {u14}

    React.useEffect(
        function() -- Line: 133; upvalues: u14 (val), u8 (val), GuiService (upval)
            if not u14 then
                return
            end

            local current = u8.current

            if current then
                pcall(function() -- Line: 139; upvalues: GuiService (upval), current (val)
                    GuiService:Select(current)
                end)
            end
        end,
        v7
    )

    return (React.createElement(
        InteractiveAlert,
        {
            isMiddleContentFocusable = false,
            title = u25.Title,
            buttonStackInfo = React.useMemo(
                function() -- Line: 145; upvalues: ButtonType (upval), u54 (val), u25 (val), u66 (val), u14 (val)
                    return {
                        buttons = {
                            {
                                buttonType = ButtonType.PrimarySystem,
                                props = {
                                    isDelayedInput = false,
                                    enableInputDelayed = false,
                                    delayInputSeconds = 1,
                                    isDisabled = false,
                                    onActivated = u54,
                                    text = u25.OkayButton,
                                    buttonRef = u66,
                                },
                                isDefaultChild = u14,
                            },
                        },
                    }
                end,
                {u54, u25.OkayButton, u14, u66}
            ),
            middleContent = v4,
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = v1,
            defaultChildRef = if not u14 then nil else u8,
            isRoactGamepadEnabled = u14,
            onCloseClicked = u54,
        }
    ))
end))