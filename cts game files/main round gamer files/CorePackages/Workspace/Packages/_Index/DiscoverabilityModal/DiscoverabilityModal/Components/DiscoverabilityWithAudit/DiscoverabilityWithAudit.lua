-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Components.DiscoverabilityWithAudit.DiscoverabilityWithAudit
-- Decompile time: 3.81 ms

local DiscoverabilityModal = script:FindFirstAncestor("DiscoverabilityModal")
local Parent = DiscoverabilityModal.Parent
local React = require(Parent.React)
local Analytics = DiscoverabilityModal.Analytics
local useAnalytics = require(Analytics.useAnalytics)
local EventNames = require(Analytics.Enums.EventNames)
local Constants = require(DiscoverabilityModal.Common.Constants)
local LegallySensitiveContent = require(Parent.LegallySensitiveContent)
local useLegallySensitiveContentAndActions = LegallySensitiveContent.useLegallySensitiveContentAndActions
local ConsentName = LegallySensitiveContent.ConsentName
local useNavigation = require(Parent.Navigation).useNavigation
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UpdateIsDiscoverabilityUnset = require(Parent.SocialModalsCommon).Actions.UpdateIsDiscoverabilityUnset
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant

return function(a1)
    -- Line: 24
    -- upvalues: useNavigation (val), useDispatch (val), useAnalytics (val), useLegallySensitiveContentAndActions (val)
    -- upvalues: ConsentName (val), React (val), EventNames (val), Constants (val), UpdateIsDiscoverabilityUnset (val)
    -- upvalues: ButtonVariant (val), Dialog (val), DialogSize (val)
    local u2 = useNavigation()
    local u4 = useDispatch()
    local u6 = useAnalytics()
    local v1, v2 = useLegallySensitiveContentAndActions(ConsentName.phoneNumberDiscoverabilityUpsell, "generic-lua-discoverability-setting-upsell")
    local wordsOfConsent = v1.wordsOfConsent
    local updateSettingWithAuditing = v2.updateSettingWithAuditing

    React.useEffect(
        function() -- Line: 37; upvalues: u6 (val), EventNames (upval), Constants (upval)
            u6.fireAnalyticsEvent(
                EventNames.DiscoverabilityModalLoad,
                {version = "audit_version", wordingVersion = Constants.WORDING_VERSION_1}
            )
        end,
        {}
    )

    local u24 = React.useCallback(
        function() -- Line: 44; upvalues: u4 (val), UpdateIsDiscoverabilityUnset (upval)
            u4(
                UpdateIsDiscoverabilityUnset({isDiscoverabilityUnset = false})
            )
        end,
        {}
    )
    local u28 = u2.getParam(Constants.NAVIGATE_ON_ACTIVATED)

    return React.createElement(
        Dialog.Root,
        {hasBackdrop = true, size = DialogSize.Medium},
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = wordsOfConsent.title}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    DialogView = React.createElement(
                        Dialog.Text,
                        {Text = wordsOfConsent.content}
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = {
                        {
                            text = wordsOfConsent.notNow,
                            variant = ButtonVariant.Standard,
                            onActivated = function()
                                -- Line: 56
                                -- upvalues: u6 (val), EventNames (upval), Constants (upval), u24 (val), u2 (val)
                                -- upvalues: u28 (val)
                                u6.fireAnalyticsEvent(
                                    EventNames.DiscoverabilityModalClose,
                                    {selected = Constants.UNSET}
                                )

                                u24()
                                u2.pop()
                                u28()
                            end,
                        },
                        {
                            text = wordsOfConsent.turnOn,
                            variant = ButtonVariant.Emphasis,
                            onActivated = function()
                                -- Line: 68
                                -- upvalues: u6 (val), EventNames (upval), Constants (upval)
                                -- upvalues: updateSettingWithAuditing (val), u24 (val), u2 (val), u28 (val)
                                u6.fireAnalyticsEvent(
                                    EventNames.DiscoverabilityModalContinue,
                                    {selected = Constants.DISCOVERABLE}
                                )

                                updateSettingWithAuditing("phoneNumberDiscoverability", "Discoverable")
                                u24()
                                u2.pop()
                                u28()
                            end,
                        },
                    },
                }
            ),
        }
    )
end