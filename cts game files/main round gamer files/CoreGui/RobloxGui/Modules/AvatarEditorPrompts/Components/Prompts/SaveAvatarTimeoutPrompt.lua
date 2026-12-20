-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.SaveAvatarTimeoutPrompt
-- Decompile time: 3.64 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local useSignalState = require(CorePackages.Packages.SignalsReact).useSignalState
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local useDispatch = require(CorePackages.Workspace.Packages.RoactUtils).Hooks.RoactRodux.useDispatch
local AvatarExperienceCommon = require(CorePackages.Workspace.Packages.AvatarExperienceCommon)
local AXPartialPageModal = AvatarExperienceCommon.Components.AXPartialPageModal
local getTimeoutStatusStore = AvatarExperienceCommon.Stores.getTimeoutStatusStore
local formatTimeoutEndTime = AvatarExperienceCommon.Utils.formatTimeoutEndTime
local LabelAbuseTypeMapping = AvatarExperienceCommon.Constants.LabelAbuseTypeMapping
local Foundation = require(CorePackages.Packages.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local Parent = script.Parent.Parent.Parent
local CloseOpenPrompt = require(Parent.Thunks.CloseOpenPrompt)

return function()
    -- Line: 26
    -- upvalues: useDispatch (val), getTimeoutStatusStore (val), useSignalState (val), React (val)
    -- upvalues: CloseOpenPrompt (val), LabelAbuseTypeMapping (val), useLocalization (val), formatTimeoutEndTime (val)
    -- upvalues: AXPartialPageModal (val), ButtonVariant (val), InputSize (val), View (val), Text (val)
    local u1 = useDispatch()
    local v1 = useSignalState(getTimeoutStatusStore().getTimeoutDetails)
    local v2 = {u1}
    local v3 = React.useCallback(
        function() -- Line: 31; upvalues: u1 (val), CloseOpenPrompt (upval)
            u1(CloseOpenPrompt)
        end,
        v2
    )
    local v4 = useLocalization({
        titleText = "Feature.Timeout.Prompt.SaveTitleText",
        closeText = "Feature.Timeout.Label.OK",
        bodyText = {
            "Feature.Timeout.Prompt.BodyText",
            rule = (useLocalization({
                rule = v1 and LabelAbuseTypeMapping and LabelAbuseTypeMapping[v1.labelTranslationKey]
                    or "Feature.NotApproved.Label.AbuseType.Other",
            })).rule
                or "",
            time = if not v1 then "" else formatTimeoutEndTime(v1.endDate),
        },
    })

    return React.createElement(
        AXPartialPageModal,
        {
            onBackgroundPress = v3,
            buttonStackProps = {
                rowLayout = false,
                buttons = {
                    {
                        props = {
                            onActivated = v3,
                            text = v4.closeText,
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
                            Text = v4.titleText,
                        }
                    ),
                    PromptBodyText = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-align-x-left text-body-large text-wrap font-family-code",
                            LayoutOrder = 3,
                            Text = v4.bodyText,
                        }
                    ),
                }
            ),
        }
    )
end