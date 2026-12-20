-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.BiometricChallenge.PersonaLiveness.PersonaLivenessHosted
-- Decompile time: 9.37 ms

local Parent = script:FindFirstAncestor("GenericChallenges").Parent
local React = require(Parent.React)
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FullscreenPageWithSafeArea = (require(Parent.AppBlox)).FullscreenPageWithSafeArea
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local View = Foundation.View
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local FillBehavior = Foundation.Enums.FillBehavior
local Loading = Foundation.Loading
local Text = Foundation.Text
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum

return function(a1)
    -- Line: 35
    -- upvalues: useRoactService (val), AppLinking (val), React (val), useLocalization (val)
    -- upvalues: FullscreenPageWithSafeArea (val), FocusNavigableSurfaceWrapper (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), Dialog (val), DialogSize (val), View (val), Loading (val)
    -- upvalues: Text (val), Button (val), ButtonVariant (val), InputSize (val), FillBehavior (val)
    -- types: a1: table
    local webLink = a1.webLink
    local onCancel = a1.onCancel
    local sessionId = a1.sessionId
    local u6 = useRoactService(AppLinking)
    local v1, u11 = React.useState(false)
    local v2 = {u6, webLink, sessionId}
    local v3 = React.useCallback(
        function() -- Line: 44; upvalues: u11 (val), u6 (val), webLink (val)
            u11(true)
            u6:openURL(webLink)
        end,
        v2
    )
    local v4 = {onCancel, sessionId}
    local v5 = React.useCallback(
        function() -- Line: 49; upvalues: onCancel (val)
            onCancel()
        end,
        v4
    )
    v2 = useLocalization({
        title = "Feature.BiometricChallenge.Title.ConfirmHuman",
        bodyText = "Feature.BiometricChallenge.Content.LivenessHostedPrompt",
        loadingText = "Feature.BiometricChallenge.Content.Loading",
        continueButton = "Feature.BiometricChallenge.Action.Continue",
        cancelButton = "Feature.BiometricChallenge.Action.Cancel",
    })
    local createElement = React.createElement
    local v6 = {
        DisplayOrder = 200,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {}
    local createElement_3 = React.createElement
    local v9 = {
        isIsolated = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ModerationOverlay,
    }
    local v10 = {}
    local createElement_4 = React.createElement
    local Root = Dialog.Root
    local v11 = {hasBackdrop = true, size = DialogSize.Medium}
    local v12 = {
        DialogTitle = not v1 and React.createElement(
            Dialog.Title,
            {LayoutOrder = 1, text = v2.title}
        ),
    }
    local createElement_6 = React.createElement
    local Content = Dialog.Content
    local v13 = {}
    local createElement_7 = React.createElement
    local v14 = {
        Loading = v1
            and React.createElement(
                View,
                {LayoutOrder = 1, tag = "auto-xy margin-top-medium"},
                {
                    (React.createElement(
                        Loading,
                        {}
                    )),
                }
            ),
    }
    local v15 = v1
        and React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "text-wrap auto-y size-full-0 text-body-medium",
                Text = v2.loadingText,
            }
        )
        or React.createElement(
            Dialog.Text,
            {LayoutOrder = 2, Text = v2.bodyText}
        )
    v14.DialogBody = v15
    v14.DialogFooter = React.createElement(
        View,
        {tag = "row size-full-0 auto-y gap-small", LayoutOrder = 3},
        {
            CancelButton = React.createElement(
                Button,
                {
                    LayoutOrder = 1,
                    variant = ButtonVariant.Standard,
                    size = InputSize.Medium,
                    text = v2.cancelButton,
                    fillBehavior = FillBehavior.Fill,
                    onActivated = v5,
                }
            ),
            ContinueButton = not v1
                and React.createElement(
                    Button,
                    {
                        icon = "icons/navigation/externallink_medium",
                        LayoutOrder = 2,
                        variant = ButtonVariant.Emphasis,
                        size = InputSize.Medium,
                        text = v2.continueButton,
                        fillBehavior = FillBehavior.Fill,
                        onActivated = v3,
                    }
                ),
        }
    )
    v13.DialogView = createElement_7(
        View,
        {tag = "col fill auto-xy items-center gap-medium"},
        v14
    )
    v12.DialogContent = createElement_6(Content, nil, v13)
    v10.Dialog = createElement_4(Root, v11, v12)
    v8.FocusNavigableSurface = createElement_3(FocusNavigableSurfaceWrapper, v9, v10)
    v7.Overlay = createElement_2(
        FullscreenPageWithSafeArea,
        {includeStatusBar = false},
        v8
    )

    return createElement("ScreenGui", v6, v7)
end