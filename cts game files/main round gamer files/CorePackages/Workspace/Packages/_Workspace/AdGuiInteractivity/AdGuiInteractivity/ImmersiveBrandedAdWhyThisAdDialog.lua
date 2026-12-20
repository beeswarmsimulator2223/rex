-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.ImmersiveBrandedAdWhyThisAdDialog
-- Decompile time: 5.72 ms

local AdGuiInteractivity = script:FindFirstAncestor("AdGuiInteractivity")
local Parent = AdGuiInteractivity.Parent
local React = require(Parent.React)
local LinkingProtocol = require(Parent.LinkingProtocol)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local AdsInteractivityTelemetry = require(AdGuiInteractivity.AdsInteractivityTelemetry)
local default = LinkingProtocol.LinkingProtocol.default
local Dialog = Foundation.Dialog
local View = Foundation.View
local Button = Foundation.Button
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local useLocalization = Localization.Hooks.useLocalization
local u39 = game:DefineFastString("ImmersiveBrandedAdsLearnMoreUrl", "www.roblox.com")

return function(a1)
    -- Line: 27
    -- upvalues: useLocalization (val), React (val), default (val), u39 (val), AdsInteractivityTelemetry (val)
    -- upvalues: Dialog (val), DialogSize (val), View (val), Button (val), ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local v1 = a1.advertiserName or ""
    local v2 = useLocalization({
        WhyThisAdText = "CoreScripts.Ads.Label.WhyThisAd",
        CloseButtonText = "CoreScripts.Ads.Action.Close",
        StaticBodyText = "CoreScripts.Ads.Label.InExperienceDisclosureStatic",
        LearnMoreLinkText = "InGame.CommonUI.Badge.Popup.LearnMoreLink",
        DynamicAdvertiserBodyText = {"CoreScripts.Ads.ImmersiveBrandedAds.WhyThisAd", AdvertiserName = v1},
    })
    local StaticBodyText = v2.StaticBodyText

    if v1 ~= "" then
        StaticBodyText = v2.DynamicAdvertiserBodyText
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            dialog = React.createElement(
                Dialog.Root,
                {
                    size = DialogSize.Small,
                    onClose = React.useCallback(
                        function(a1_2) -- Line: 53; upvalues: a1 (val)
                            a1.onDismiss()
                        end,
                        {a1.onDismiss}
                    ),
                },
                {
                    dialogTitle = React.createElement(
                        Dialog.Title,
                        {text = v2.WhyThisAdText}
                    ),
                    dialogContent = React.createElement(
                        Dialog.Content,
                        nil,
                        {
                            content = React.createElement(
                                View,
                                {tag = "col size-full-0 auto-y gap-small"},
                                {
                                    dialogText = React.createElement(
                                        Dialog.Text,
                                        {LayoutOrder = 1, Text = StaticBodyText}
                                    ),
                                    link = React.createElement(
                                        Button,
                                        {
                                            LayoutOrder = 2,
                                            icon = "icons/navigation/externallink",
                                            text = v2.LearnMoreLinkText,
                                            variant = ButtonVariant.Link,
                                            onActivated = React.useCallback(
                                                function()
                                                    -- Line: 46
                                                    -- upvalues: default (upval), u39 (upval)
                                                    -- upvalues: AdsInteractivityTelemetry (upval), a1 (val)
                                                    (default:openURL(u39)):catch(function(a1_2)
                                                        -- Line: 47
                                                        -- upvalues: AdsInteractivityTelemetry (upval), a1 (upval)
                                                        AdsInteractivityTelemetry.logImmersiveBrandedAdLinkingFailedCounter("whyThisAd.learnMore")
                                                        a1.onDismiss()
                                                    end)
                                                end,
                                                {a1.onDismiss}
                                            ),
                                            size = InputSize.Small,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                    dialogActions = React.createElement(
                        Dialog.Actions,
                        {
                            actions = {
                                {
                                    text = v2.CloseButtonText,
                                    variant = ButtonVariant.Standard,
                                    onActivated = a1.onDismiss,
                                },
                            },
                        }
                    ),
                }
            ),
            modal = React.createElement(
                "TextButton",
                {
                    Text = "",
                    BackgroundTransparency = 1,
                    Modal = true,
                    Size = UDim2.new(0, 0, 0, 0),
                }
            ),
        }
    )
end