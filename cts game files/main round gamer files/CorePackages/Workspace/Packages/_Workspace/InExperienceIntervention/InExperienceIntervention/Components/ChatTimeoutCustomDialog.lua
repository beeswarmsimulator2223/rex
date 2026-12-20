-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Components.ChatTimeoutCustomDialog
-- Decompile time: 12.90 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local React = require(Parent.React)
local InterventionContestFeedbackFooter = require(InExperienceIntervention.Components.InterventionContestFeedbackFooter)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useStyle = UIBlox.Core.Style.useStyle
local Constants = require(Parent.InterventionShared).Utils.Constants
local InExperienceInterventionAnalytics = require(InExperienceIntervention.InExperienceInterventionAnalytics)
local View = Foundation.View
local Button = Foundation.Button
local ScrollView = Foundation.ScrollView
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local useTokens = Foundation.Hooks.useTokens
local useProperty = require(Parent.GuiObjectUtils).useProperty
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local u71 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)

function ChatTimeoutCustomDialog(a1)
    -- Line: 39
    -- upvalues: useLayerCollector (val), React (val), useTokens (val), useStyle (val), useLocalization (val)
    -- upvalues: Constants (val), useProperty (val), InExperienceInterventionAnalytics (val), PartialPageModal (val)
    -- upvalues: ScrollView (val), ScrollBarVisibility (val), ReactFocusNavigation (val), u71 (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), View (val), Text (val), Button (val), ButtonVariant (val)
    -- upvalues: FillBehavior (val), InterventionContestFeedbackFooter (val)
    -- types: a1: table
    local u2 = useLayerCollector()
    local u8 = React.useRef(DateTime.now().UnixTimestampMillis)
    local v1 = React.useRef(nil)
    local v2, u17 = React.useState(0)
    local v3 = useTokens()
    local v4 = useStyle()
    local v5 = useLocalization(Constants.localizationKeys)
    local u29 = useProperty(v1, "AbsoluteSize")
    local v6 = {u8}
    local v7 = React.useCallback(
        function() -- Line: 53; upvalues: InExperienceInterventionAnalytics (upval), u8 (val), a1 (val)
            InExperienceInterventionAnalytics.sendAnalyticsEvent(InExperienceInterventionAnalytics.Constants.EventTypes.CtaClicked, InExperienceInterventionAnalytics.Constants.InterventionTypes.Timeout, u8.current, a1.eventId, a1.violatingChatLine, a1.duration)
            a1.onDismiss()
        end,
        v6
    )
    local v8 = {u8}

    React.useEffect(
        function() -- Line: 65; upvalues: InExperienceInterventionAnalytics (upval), u8 (val), a1 (val)
            InExperienceInterventionAnalytics.sendAnalyticsEvent(InExperienceInterventionAnalytics.Constants.EventTypes.ModalAppeared, InExperienceInterventionAnalytics.Constants.InterventionTypes.Timeout, u8.current, a1.eventId, a1.violatingChatLine, a1.duration)
        end,
        v8
    )

    local useEffect_2 = React.useEffect
    v8 = {u2.absoluteSize.Y, u29}

    useEffect_2(
        function() -- Line: 76; upvalues: u29 (val), u2 (val), Constants (upval), u17 (val)
            local Y = if not u29 then 0 else u29.Y
            u17((math.min(u2.absoluteSize.Y - Constants.UNIBAR_HEIGHT - Constants.DIALOG_HEADER_HEIGHT, Y)))
        end,
        v8
    )

    return React.createElement(
        PartialPageModal,
        {title = v5.TextChatSuspensionText, screenSize = u2.absoluteSize},
        {
            ScrollView = React.createElement(
                ScrollView,
                {
                    Size = UDim2.new(1, 0, 0, v2),
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.new(1, 0, 1, 0),
                        scrollBarVisibility = ScrollBarVisibility.Always,
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                    },
                },
                {
                    FocusNavigationCoreScriptsProvider = React.createElement(
                        ReactFocusNavigation.FocusNavigationContext.Provider,
                        {value = u71},
                        {
                            FocusNavigationCoreScriptsWrapper = React.createElement(
                                FocusRoot,
                                {
                                    isIsolated = true,
                                    isAutoFocusRoot = true,
                                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                                    frameProps = {
                                        Size = UDim2.new(1, 0, 0, 0),
                                        AutomaticSize = Enum.AutomaticSize.Y,
                                    },
                                },
                                {
                                    InnerContent = React.createElement(
                                        View,
                                        {
                                            tag = "col gap-large align-x-center align-y-center padding-x-small padding-top-large",
                                            ref = v1,
                                            Size = UDim2.new(1, -Constants.SCROLL_BAR_WIDTH, 0, 0),
                                            AutomaticSize = Enum.AutomaticSize.Y,
                                        },
                                        {
                                            ChatDisabledText = React.createElement(
                                                Text,
                                                {
                                                    LayoutOrder = 1,
                                                    TextWrapped = true,
                                                    Text = if not (a1.duration <= 60) then
                                                        useLocalization({value = {Constants.localizationKeys.CannotSendText, number = math.ceil(a1.duration / 60)}}).value
                                                    else
                                                        v5.CannotSend1MinText,
                                                    textStyle = v4.Theme.TextEmphasis,
                                                    fontStyle = v3.Typography.LabelLarge,
                                                    Size = UDim2.new(1, 0, 0, 0),
                                                    TextXAlignment = Enum.TextXAlignment.Center,
                                                    TextYAlignment = Enum.TextYAlignment.Center,
                                                    AutomaticSize = Enum.AutomaticSize.Y,
                                                }
                                            ),
                                            WarningTextLabel = React.createElement(
                                                Text,
                                                {
                                                    LayoutOrder = 2,
                                                    tag = "padding-small size-full-800 text-wrap",
                                                    TextWrapped = true,
                                                    Text = v5.MayLoseAccessText,
                                                    AutomaticSize = Enum.AutomaticSize.Y,
                                                }
                                            ),
                                            UnderstandButtonFrame = React.createElement(
                                                View,
                                                {LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y},
                                                {UnderstandButton = React.createElement(
                                                    Button,
                                                    {
                                                        text = v5.IUnderstandText,
                                                        variant = ButtonVariant.Standard,
                                                        onActivated = v7,
                                                        fillBehavior = FillBehavior.Fill,
                                                        FillDirection = Enum.FillDirection.Horizontal,
                                                    }
                                                )}
                                            ),
                                            FeedbackFrame = React.createElement(
                                                View,
                                                {LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y},
                                                {FeedbackFooter = React.createElement(
                                                    InterventionContestFeedbackFooter,
                                                    {
                                                        onDismiss = a1.onDismiss,
                                                        renderTimestamp = u8.current,
                                                        interventionType = InExperienceInterventionAnalytics.Constants.InterventionTypes.Timeout,
                                                        eventId = a1.eventId,
                                                        violatingChatLine = a1.violatingChatLine,
                                                        duration = a1.duration,
                                                    }
                                                )}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

return ChatTimeoutCustomDialog