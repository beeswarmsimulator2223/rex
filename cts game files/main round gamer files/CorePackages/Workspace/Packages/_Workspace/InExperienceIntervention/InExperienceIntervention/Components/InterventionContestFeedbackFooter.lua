-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Components.InterventionContestFeedbackFooter
-- Decompile time: 8.95 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local Constants = require(Parent.InterventionShared).Utils.Constants
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local useStyle = UIBlox.Core.Style.useStyle
local Text = Foundation.Text
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonSize = Foundation.Enums.ButtonSize
local FillBehavior = Foundation.Enums.FillBehavior
local View = Foundation.View
local Images = UIBlox.App.ImageSet.Images
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local u43 = Images["icons/actions/accept"]
local InExperienceInterventionAnalytics = require(InExperienceIntervention.InExperienceInterventionAnalytics)
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector

function getDynamicViewTagForTranslatedText(a1, a2, a3) -- Line: 33; upvalues: Constants (val)
    local v1 = "align-x-center align-y-center row"
    local v2 = (string.len(a1)) + string.len(a2)

    if not (Constants.MAX_CHARACTERS_IN_SHORT_LINE <= v2) then
        if Constants.MAX_CHARACTERS_IN_LONG_LINE <= v2 then
            v1 = "align-x-center align-y-center col flex-fill"
        end
    elseif a3 < Constants.SMALL_SCREEN_THRESHOLD or Constants.MAX_CHARACTERS_IN_LONG_LINE <= v2 then
        v1 = "align-x-center align-y-center col flex-fill"
    end

    return v1
end

function InterventionFeedbackFooter(a1)
    -- Line: 45
    -- upvalues: useLocalization (val), Constants (val), useLayerCollector (val), useStyle (val)
    -- upvalues: NotificationModalsManager (val), u43 (val), InExperienceInterventionAnalytics (val), React (val)
    -- upvalues: View (val), Text (val), Button (val), ButtonVariant (val), ButtonSize (val), FillBehavior (val)
    -- types: a1: table
    local u4 = useLocalization(Constants.localizationKeys)
    local v1 = useLayerCollector()
    local v2 = getDynamicViewTagForTranslatedText(u4.MistakeText, u4.LetUsKnowLinkText, v1.absoluteSize.X)
    local u14 = useStyle()

    return React.createElement(
        View,
        {
            BackgroundTransparency = 1,
            Wraps = true,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            tag = v2,
        },
        {
            MistakeTextLabelFrame = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0.5, 0, 0, Constants.TIMEOUT_INLINE_HEIGHT),
                    AutomaticSize = Enum.AutomaticSize.X,
                },
                {
                    MistakeTextLabel = React.createElement(
                        Text,
                        {
                            tag = "padding-small text-align-x-center size-1200-900",
                            Text = u4.MistakeText,
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            AutomaticSize = Enum.AutomaticSize.X,
                        }
                    ),
                }
            ),
            LinkFrame = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0.5, 0, 0, Constants.TIMEOUT_INLINE_HEIGHT),
                    AutomaticSize = Enum.AutomaticSize.X,
                },
                {
                    Button = React.createElement(
                        Button,
                        {
                            text = u4.LetUsKnowLinkText,
                            variant = ButtonVariant.Text,
                            onActivated = function()
                                -- Line: 55
                                -- upvalues: a1 (val), NotificationModalsManager (upval), u43 (upval), u4 (val)
                                -- upvalues: u14 (val), InExperienceInterventionAnalytics (upval)
                                a1.onDismiss()

                                NotificationModalsManager.SetUIBloxToast({
                                    iconImage = u43,
                                    toastTitle = u4.TakeALookText,
                                    toastSubtitle = u4.FeedbackHelpsText,
                                    sequenceNumber = DateTime.now().UnixTimestamp,
                                    iconColorStyle = {
                                        Transparency = 0,
                                        Color = u14.Tokens.Color.System.Success.Color3,
                                    },
                                })

                                InExperienceInterventionAnalytics.sendAnalyticsEvent(InExperienceInterventionAnalytics.Constants.EventTypes.AppealClicked, a1.interventionType, a1.renderTimestamp, a1.eventId, a1.violatingChatLine, a1.duration)
                            end,
                            size = ButtonSize.Small,
                            fillBehavior = FillBehavior.Fill,
                        }
                    ),
                }
            ),
        }
    )
end

return InterventionFeedbackFooter