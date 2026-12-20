-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.ErrorSheetContent
-- Decompile time: 10.81 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local ErrorReason = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local completeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)
local Sheet = Foundation.Sheet
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Button = Foundation.Button
local IconName = Foundation.Enums.IconName
local useTokens = Foundation.Hooks.useTokens
local FillBehavior = Foundation.Enums.FillBehavior
local ButtonVariant = Foundation.Enums.ButtonVariant

local function mapErrorReasonToCopy(a1, a2) -- Line: 32; upvalues: ErrorReason (val); types: a2: table
    local v1 = {}
    v1[ErrorReason.GenericError] = {a2.GenericErrorTitle, a2.GenericErrorBody}
    v1[ErrorReason.AlreadySubscribed] = {a2.AlreadySubscribedTitle, a2.AlreadySubscribedBody}
    v1[ErrorReason.UnsupportedPlatform] = {a2.UnsupportedPlatformTitle, a2.UnsupportedPlatformBody}
    v1[ErrorReason.ReferralIneligible] = {a2.GenericErrorTitle, a2.ReferralIneligibleBody}
    v1[ErrorReason.ReferralSelfReferral] = {a2.GenericErrorTitle, a2.ReferralSelfReferralBody}
    local v2 = v1[a1]

    if v2 then
        return {title = v2[1], body = v2[2]}
    end

    return {title = a2.GenericErrorTitle, body = a2.GenericErrorBody}
end

return function()
    -- Line: 63
    -- upvalues: RobloxSubscriptionStore (val), SignalsReact (val), useTokens (val), useLocalization (val), React (val)
    -- upvalues: mapErrorReasonToCopy (val), completeRobloxSubscriptionUpsellFlow (val), Sheet (val), View (val)
    -- upvalues: Text (val), Icon (val), IconName (val), Button (val), FillBehavior (val), ButtonVariant (val)
    local u6 = SignalsReact.useSignalState((RobloxSubscriptionStore.get()).getErrorReason)
    local u8 = useTokens()
    local u11 = useLocalization({
        okButton = "Features.Transfers.Action.Ok",
        GenericErrorTitle = "Feature.RobloxSubscription.Title.GenericError",
        GenericErrorBody = "Feature.RobloxSubscription.Body.GenericError",
        AlreadySubscribedTitle = "Feature.RobloxSubscription.Title.AlreadySubscribed",
        AlreadySubscribedBody = "Feature.RobloxSubscription.Body.AlreadySubscribed",
        UnsupportedPlatformTitle = "Feature.RobloxSubscription.Title.UnsupportedPlatform",
        UnsupportedPlatformBody = "Feature.RobloxSubscription.Body.UnsupportedPlatform",
        ReferralIneligibleBody = "Feature.RobloxSubscription.Description.NoLongerValidReferralGenericError",
        ReferralSelfReferralBody = "Feature.RobloxSubscription.Message.AlreadySubscribed",
    })
    local v1 = {u6, u11}
    local u18 = React.useMemo(
        function() -- Line: 79; upvalues: mapErrorReasonToCopy (upval), u6 (val), u11 (val)
            return (mapErrorReasonToCopy(u6, u11))
        end,
        v1
    )
    local u23 = React.useCallback(
        function() -- Line: 83; upvalues: completeRobloxSubscriptionUpsellFlow (upval)
            completeRobloxSubscriptionUpsellFlow()
        end,
        {}
    )

    return React.useMemo(
        function()
            -- Line: 87
            -- upvalues: React (upval), Sheet (upval), View (upval), Text (upval), u18 (val), Icon (upval)
            -- upvalues: IconName (upval), u8 (val), Button (upval), u11 (val), u23 (val), FillBehavior (upval)
            -- upvalues: ButtonVariant (upval)
            return {
                Header = React.createElement(
                    Sheet.Header,
                    {hasCloseAffordance = true},
                    {
                        TitleRow = React.createElement(
                            View,
                            {LayoutOrder = 1, tag = "auto-xy gap-small row"},
                            {
                                Title = React.createElement(
                                    Text,
                                    {
                                        tag = "auto-xy text-heading-small content-emphasis text-align-x-center",
                                        Text = u18.title,
                                    }
                                ),
                            }
                        ),
                    }
                ),
                Content = React.createElement(
                    Sheet.Content,
                    {LayoutOrder = 2},
                    {
                        Body = React.createElement(
                            View,
                            {tag = "col size-full-0 auto-y align-x-center gap-medium padding-x-large"},
                            {
                                CenterIcon = React.createElement(
                                    Icon,
                                    {
                                        LayoutOrder = 1,
                                        name = IconName.TriangleExclamation,
                                        size = u8.Size.Size_1200,
                                    }
                                ),
                                BodyText = React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 2,
                                        tag = "size-full-0 auto-y text-body-medium content-default text-align-x-center text-wrap",
                                        Text = u18.body,
                                    }
                                ),
                            }
                        ),
                    }
                ),
                Actions = React.createElement(
                    Sheet.Actions,
                    {LayoutOrder = 3},
                    {
                        React.createElement(
                            View,
                            {
                                LayoutOrder = 1,
                                tag = "row wrap auto-xy align-y-center align-x-center size-full-0 gap-medium",
                            },
                            {
                                React.createElement(
                                    Button,
                                    {
                                        LayoutOrder = 1,
                                        text = u11.okButton,
                                        onActivated = u23,
                                        fillBehavior = FillBehavior.Fill,
                                        variant = ButtonVariant.Emphasis,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        end,
        {u18, u11.okButton, u23}
    )
end