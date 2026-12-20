-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Components.ChatNudgeCustomDialog
-- Decompile time: 25.52 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Players = game:GetService("Players")
local Parent = InExperienceIntervention.Parent
local Constants = require(Parent.InterventionShared).Utils.Constants
local React = require(Parent.React)
local InterventionContestFeedbackFooter = require(InExperienceIntervention.Components.InterventionContestFeedbackFooter)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local Text = Foundation.Text
local View = Foundation.View
local Button = Foundation.Button
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useStyle = UIBlox.Core.Style.useStyle
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector
local LocalPlayer = Players.LocalPlayer
local InExperienceInterventionAnalytics = require(InExperienceIntervention.InExperienceInterventionAnalytics)
local ScrollView = Foundation.ScrollView
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local useProperty = require(Parent.GuiObjectUtils).useProperty
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local u77 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)

function ChatNudgeCustomDialog(a1)
    -- Line: 41
    -- upvalues: React (val), InExperienceInterventionAnalytics (val), useLocalization (val), Constants (val)
    -- upvalues: useStyle (val), useLayerCollector (val), useTokens (val), useProperty (val), LocalPlayer (val)
    -- upvalues: View (val), Text (val), PartialPageModal (val), ScrollView (val), ScrollBarVisibility (val)
    -- upvalues: ReactFocusNavigation (val), u77 (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: Button (val), ButtonVariant (val), FillBehavior (val), InterventionContestFeedbackFooter (val)
    -- types: a1: table
    local u6 = React.useRef(DateTime.now().UnixTimestampMillis)
    local v1 = React.useRef(nil)
    local v2, u15 = React.useState(0)
    local v3 = {u6}

    React.useEffect(
        function() -- Line: 45; upvalues: InExperienceInterventionAnalytics (upval), u6 (val), a1 (val)
            InExperienceInterventionAnalytics.sendAnalyticsEvent(InExperienceInterventionAnalytics.Constants.EventTypes.ModalAppeared, InExperienceInterventionAnalytics.Constants.InterventionTypes.Nudge, u6.current, a1.eventId, a1.violatingChatLine, nil)
        end,
        v3
    )

    local v4 = useLocalization(Constants.localizationKeys)
    local v5 = useStyle()
    local u29 = useLayerCollector()
    local v6 = useTokens()
    local u35 = useProperty(v1, "AbsoluteSize")
    local useEffect_2 = React.useEffect
    local v7 = {u29.absoluteSize.Y, u35}

    useEffect_2(
        function() -- Line: 64; upvalues: u35 (val), u29 (val), Constants (upval), u15 (val)
            local Y = if not u35 then 0 else u35.Y
            u15((math.min(u29.absoluteSize.Y - Constants.UNIBAR_HEIGHT - Constants.DIALOG_HEADER_HEIGHT, Y)))
        end,
        v7
    )

    return React.createElement(
        PartialPageModal,
        {title = v4.ChatBreaksRulesText, screenSize = u29.absoluteSize},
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
                        {value = u77},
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
                                            MiddleContent = if not a1.violatingChatLine then
                                                nil
                                            else
                                                React.createElement(
                                                    View,
                                                    {LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y},
                                                    {Layout = React.createElement(
                                                        "UIListLayout",
                                                        {HorizontalAlignment = Enum.HorizontalAlignment.Center, FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, Constants.STANDARD_PADDING / 2)}
                                                    ), ChatIncludesTextFrame = React.createElement(
                                                        View,
                                                        {LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y},
                                                        {ChatIncludesText = React.createElement(
                                                            Text,
                                                            {
                                                                Text = v4.ChatIncludesText,
                                                                fontStyle = v6.Typography.BodySmall,
                                                                TextXAlignment = Enum.TextXAlignment.Left,
                                                                AnchorPoint = Vector2.new(0, 0),
                                                                AutomaticSize = Enum.AutomaticSize.XY,
                                                            }
                                                        )}
                                                    ), ViolatingTextFrame = React.createElement(
                                                        View,
                                                        {
                                                            LayoutOrder = 2,
                                                            BackgroundTransparency = 0,
                                                            tag = "col gap-small align-x-center align-y-center padding-x-large radius-medium stroke-default",
                                                            Size = UDim2.new(1, 0, 0, Constants.VIOLATION_HEIGHT),
                                                            BackgroundColor3 = v5.Theme.BackgroundUIDefault.Color,
                                                        },
                                                        {ViolationText = React.createElement(
                                                            Text,
                                                            {
                                                                LayoutOrder = 2,
                                                                TextWrapped = true,
                                                                Text = if not LocalPlayer then
                                                                    a1.violatingChatLine
                                                                else
                                                                    ("%*: %*"):format(LocalPlayer.DisplayName, a1.violatingChatLine),
                                                                textStyle = v5.Theme.TextMuted,
                                                                fontStyle = v5.Font.Body,
                                                                Size = UDim2.new(1, 0, 0, 0),
                                                                TextXAlignment = Enum.TextXAlignment.Left,
                                                                TextYAlignment = Enum.TextYAlignment.Center,
                                                                AutomaticSize = Enum.AutomaticSize.Y,
                                                                TextTruncate = Enum.TextTruncate.AtEnd,
                                                            }
                                                        )}
                                                    )}
                                                ),
                                            WarningText = React.createElement(
                                                Text,
                                                {
                                                    LayoutOrder = 3,
                                                    TextWrapped = true,
                                                    Text = v4.TextChatMayBeSuspendedText,
                                                    textStyle = v5.Theme.TextEmphasis,
                                                    fontStyle = v5.Font.Body,
                                                    Size = UDim2.new(1, 0, 0, 0),
                                                    TextXAlignment = Enum.TextXAlignment.Center,
                                                    TextYAlignment = Enum.TextYAlignment.Center,
                                                    AutomaticSize = Enum.AutomaticSize.Y,
                                                }
                                            ),
                                            UnderstandButtonFrame = React.createElement(
                                                View,
                                                {LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y},
                                                {UnderstandButton = React.createElement(
                                                    Button,
                                                    {
                                                        text = v4.IUnderstandText,
                                                        variant = ButtonVariant.Standard,
                                                        onActivated = React.useCallback(
                                                            function()
                                                                -- Line: 75
                                                                -- upvalues: InExperienceInterventionAnalytics (upval)
                                                                -- upvalues: u6 (val), a1 (val)
                                                                InExperienceInterventionAnalytics.sendAnalyticsEvent(InExperienceInterventionAnalytics.Constants.EventTypes.CtaClicked, InExperienceInterventionAnalytics.Constants.InterventionTypes.Nudge, u6.current, a1.eventId, a1.violatingChatLine, nil)
                                                                a1.onDismiss()
                                                            end,
                                                            {u6}
                                                        ),
                                                        fillBehavior = FillBehavior.Fill,
                                                        FillDirection = Enum.FillDirection.Horizontal,
                                                    }
                                                )}
                                            ),
                                            FeedbackFrame = React.createElement(
                                                View,
                                                {LayoutOrder = 5, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y},
                                                {FeedbackFooter = React.createElement(
                                                    InterventionContestFeedbackFooter,
                                                    {
                                                        onDismiss = a1.onDismiss,
                                                        renderTimestamp = u6.current,
                                                        interventionType = InExperienceInterventionAnalytics.Constants.InterventionTypes.Nudge,
                                                        eventId = a1.eventId,
                                                        violatingChatLine = a1.violatingChatLine,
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

return ChatNudgeCustomDialog