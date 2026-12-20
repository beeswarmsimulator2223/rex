-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Components.WhyThisAdDialog
-- Decompile time: 6.83 ms

local Parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local Button = Foundation.Button
local Dialog = Foundation.Dialog
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local InputSize = Foundation.Enums.InputSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization
local u40 = game:DefineFastFlag("LuaAppInterstitialAdLocalizedCopy", false)
local u42 = if not u40 then
    "You are seeing this ad based on non-personalized factors that may include device info, location, and age to serve you appropriate content. To change your Ad Preferences, visit the \"Privacy & Content Maturity\" page under account settings."
else
    nil
local u45 = if not u40 then
    "This may disconnect you from current experience and prevent you from rejoining the same server with your friends later."
else
    nil

return function(a1)
    -- Line: 45
    -- upvalues: useLocalization (val), u40 (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: Responsive (val), u42 (val), React (val), Dialog (val), DialogSize (val), View (val), Button (val)
    -- upvalues: ButtonVariant (val), InputSize (val), Text (val), u45 (val)
    -- types: a1: table
    local payerName = if a1.payerName == "" then a1.advertiserName else a1.payerName
    local v1 = useLocalization(
        if not u40 then
            {
                Title = "CoreScripts.Ads.Label.WhyThisAd",
                LearnMore = "InGame.CommonUI.Badge.Popup.LearnMoreLink",
            }
        else
            {
                Title = "CoreScripts.Ads.Label.WhyThisAd",
                LearnMore = "InGame.CommonUI.Badge.Popup.LearnMoreLink",
                Disclosure = "CoreScripts.Ads.Label.InterstitialAdDisclosure",
                LeaveWarning = "CoreScripts.Ads.Label.InterstitialLeaveWarning",
                PaidForBy = {"CoreScripts.Ads.Label.InterstitialAdPaidForBy", PayerName = payerName},
            }
    )
    local v2 = useFocusRoot({isAutoFocusRoot = true, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp})
    local v3 = Responsive.usePreferredInput() == Responsive.Input.Directional
    local v4 = a1.learnMoreUrl ~= ""
    local Disclosure_2 = if not u40 then
        if payerName == "" then u42 else ("%* This sponsorship was paid for by %*."):format(u42, payerName)
    else
        if payerName == "" then
            v1.Disclosure
        else
            ("%* %*"):format(v1.Disclosure, v1.PaidForBy)
    local createElement = React.createElement
    local Root = Dialog.Root
    local v5 = {disablePortal = false, hasBackdrop = true, ref = v2, size = DialogSize.Small}
    v5.onClose = if not v3 then a1.onClose else nil
    local v6 = {
        Title = React.createElement(
            Dialog.Title,
            {text = v1.Title}
        ),
    }
    local createElement_3 = React.createElement
    local Content = Dialog.Content
    local v7 = {}
    local createElement_4 = React.createElement
    local v8 = {
        Body = React.createElement(
            Dialog.Text,
            {LayoutOrder = 1, Text = Disclosure_2}
        ),
    }
    v8.LearnMore = if not v4 then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "col gap-medium size-full-0 auto-y"},
            {
                Button = React.createElement(
                    Button,
                    {
                        LayoutOrder = 1,
                        icon = "arrow-up-right-from-square",
                        text = v1.LearnMore,
                        variant = ButtonVariant.Utility,
                        size = InputSize.Medium,
                        onActivated = function() -- Line: 93; upvalues: a1 (val)
                            a1.onLearnMore(a1.learnMoreUrl)
                        end,
                    }
                ),
                LeaveWarning = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
                        Text = if not u40 then u45 else v1.LeaveWarning,
                    }
                ),
            }
        )
    v7.Column = createElement_4(
        View,
        {tag = "col gap-large size-full-0 auto-y"},
        v8
    )
    v6.Content = createElement_3(Content, nil, v7)

    return createElement(Root, v5, v6)
end