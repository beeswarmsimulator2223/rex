-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Prompts.TimeoutStatusPrompt
-- Decompile time: 3.25 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local useSignalState = require(Parent.SignalsReact).useSignalState
local sendAXCounterV2 = (require(Parent.AvatarExperienceAnalytics)).sendAXCounterV2
local Constants = require(AvatarExperienceCatalog.Constants)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AXPartialPageModal = AvatarExperienceCommon.Components.AXPartialPageModal
local getTimeoutStatusStore = AvatarExperienceCommon.Stores.getTimeoutStatusStore
local formatTimeoutEndTime = AvatarExperienceCommon.Utils.formatTimeoutEndTime
local LabelAbuseTypeMapping = AvatarExperienceCommon.Constants.LabelAbuseTypeMapping
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize

return function()
    -- Line: 31
    -- upvalues: useNavigation (val), getTimeoutStatusStore (val), useSignalState (val), React (val)
    -- upvalues: sendAXCounterV2 (val), Constants (val), RoactNavigation (val), LabelAbuseTypeMapping (val)
    -- upvalues: useLocalization (val), formatTimeoutEndTime (val), AXPartialPageModal (val), ButtonVariant (val)
    -- upvalues: InputSize (val), View (val), Text (val)
    local u1 = useNavigation()
    local u6 = useSignalState(getTimeoutStatusStore().getTimeoutDetails)

    React.useEffect(
        function() -- Line: 36; upvalues: sendAXCounterV2 (upval), Constants (upval), u6 (val)
            sendAXCounterV2(
                Constants.COUNTERS.TimeoutStatusPromptShown,
                {labelTranslationKey = if not u6 then "" else u6.labelTranslationKey}
            )
        end,
        {}
    )

    local v1 = {u1}
    local v2 = React.useCallback(
        function() -- Line: 42; upvalues: u1 (val), RoactNavigation (upval)
            u1.dispatch(RoactNavigation.Actions.back(nil))
        end,
        v1
    )
    local v3 = useLocalization({
        titleText = "Feature.Timeout.Prompt.TitleText",
        closeText = "Feature.Timeout.Label.OK",
        bodyText = {
            "Feature.Timeout.Prompt.BodyText",
            rule = (useLocalization({
                rule = u6 and LabelAbuseTypeMapping and LabelAbuseTypeMapping[u6.labelTranslationKey]
                    or "Feature.NotApproved.Label.AbuseType.Other",
            })).rule,
            time = if not u6 then "" else formatTimeoutEndTime(u6.endDate),
        },
    })

    return React.createElement(
        AXPartialPageModal,
        {
            onBackgroundPress = v2,
            buttonStackProps = {
                rowLayout = false,
                buttons = {
                    {
                        props = {
                            onActivated = v2,
                            text = v3.closeText,
                            variant = ButtonVariant.Standard,
                            size = InputSize.Medium,
                        },
                    },
                },
            },
        },
        {
            ViewFrame = React.createElement(
                View,
                {tag = "auto-y size-full-0 padding-bottom-xxlarge col align-x-left align-y-top"},
                {
                    PromptBodyTitle = React.createElement(
                        Text,
                        {
                            tag = "auto-xy padding-bottom-small text-align-x-left text-heading-small text-wrap",
                            LayoutOrder = 2,
                            Text = v3.titleText,
                        }
                    ),
                    PromptBodyText = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-align-x-left text-body-large text-wrap font-family-code",
                            LayoutOrder = 3,
                            Text = v3.bodyText,
                        }
                    ),
                }
            ),
        }
    )
end