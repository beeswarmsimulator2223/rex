-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.InExpWizardNavigator
-- Decompile time: 12.12 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local RoactNavigation = require(Parent.RoactNavigation)
local React = require(Parent.React)
local WizardContainer = require(AmpUpsell.Components.WizardContainer)
local ActionTypeEnum = (require(AmpUpsell.Common.Enums)).ActionTypeEnum
local useNavigation = require(Parent.Navigation).useNavigation
local createLazyComponent = require(Parent.RoactUtils).Components.createLazyComponent
local FAEUpsellContainer = require(AmpUpsell.Components.Upsells.FacialAgeEstimation.FAEUpsellContainer)
local IDVUpsellContainer = require(AmpUpsell.Components.Upsells.IdentityVerification.IDVUpsellContainer)
local Cryo = require(Parent.Cryo)
local AppScreens = require(AmpUpsell.Common.AppScreens)
local WebViewServiceWrapper = require(AmpUpsell.Components.WebViewServiceWrapper)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AccountSettingsUpsell = require(AmpUpsell.Components.Upsells.AccountSettingsUpsell)
local VPCUpsellContainer = require(AmpUpsell.Components.Upsells.ParentalRequest.VPCUpsellContainer)
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local RobloxSubscriptionFlowCompleteReason = RobloxSubscriptionPurchaseApp.RobloxSubscriptionFlowCompleteReason
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName

local function u74(a1)
    -- Line: 45
    -- upvalues: useNavigation (val), React (val), AppScreens (val), UrlBuilder (val), Cryo (val), ActionTypeEnum (val)
    -- upvalues: WizardContainer (val)
    local u2 = useNavigation()
    local v1 = {u2}
    local v2 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u2 (val), AppScreens (upval), UrlBuilder (upval), Cryo (upval)
            local v1 = Cryo.Dictionary.join(
                a1 or {},
                {
                    openAccountSettings = function(a1) -- Line: 49; upvalues: u2 (upval), AppScreens (upval), UrlBuilder (upval)
                        u2.push(
                            AppScreens.GenericWebPage,
                            {
                                detail = UrlBuilder.static.settings.account(),
                                extraProps = {title = a1},
                            }
                        )
                    end,
                }
            )
            u2.push(
                "AccountSettingsUpsell",
                {extraProps = v1}
            )
        end,
        v1
    )
    local v3 = {u2}
    local v4 = React.useCallback(
        function(a1) -- Line: 62; upvalues: u2 (val)
            u2.push(
                "IDVUpsell",
                {extraProps = a1}
            )
        end,
        v3
    )
    v1 = {}
    local v5 = {u2}
    v1[ActionTypeEnum.AgeEstimation] = (React.useCallback(
        function(a1) -- Line: 67; upvalues: u2 (val)
            u2.push(
                "FAEUpsell",
                {extraProps = a1}
            )
        end,
        v5
    ))
    v1[ActionTypeEnum.GovernmentId] = v4
    v5 = {u2}
    v1[ActionTypeEnum.Subscription] = (React.useCallback(
        function(a1) -- Line: 71; upvalues: u2 (val)
            u2.push(
                "SubscriptionUpsell",
                {extraProps = a1}
            )
        end,
        v5
    ))
    v5 = {u2}
    v1[ActionTypeEnum.ParentConsent] = (React.useCallback(
        function(a1) -- Line: 74; upvalues: u2 (val)
            u2.push(
                "VPCUpsell",
                {extraProps = a1}
            )
        end,
        v5
    ))
    v5 = {u2}
    v1[ActionTypeEnum.ParentLink] = (React.useCallback(
        function(a1) -- Line: 77; upvalues: u2 (val)
            u2.push(
                "VPCUpsell",
                {extraProps = a1}
            )
        end,
        v5
    ))

    return React.createElement(
        WizardContainer,
        (Cryo.Dictionary.join(
            a1 or {},
            {openUpsells = v1, openAccountSettingsUpsell = v2}
        ))
    )
end

local createRobloxStackNavigator = RoactNavigation.createRobloxStackNavigator
local v1 = {}
local v2 = {
    Wizard = {
        screen = function(a1) -- Line: 93; upvalues: useNavigation (val), React (val), u74 (val)
            local extraProps = useNavigation().getParam("extraProps")

            if not extraProps and a1 and a1.screenProps then
                extraProps = a1.screenProps.extraProps
            end

            return React.createElement(u74, extraProps)
        end,
        navigationOptions = {transparent = true, overlayEnabled = true},
    },
}
local v3 = {
    FAEUpsell = {
        screen = createLazyComponent(function() -- Line: 110; upvalues: FAEUpsellContainer (val)
            return FAEUpsellContainer
        end),
        navigationOptions = {transparent = true, overlayEnabled = true},
    },
}
local v4 = {
    IDVUpsell = {
        screen = createLazyComponent(function()
            -- Line: 121
            -- upvalues: useNavigation (val), React (val), IDVUpsellContainer (val)
            return function() -- Line: 122; upvalues: useNavigation (upval), React (upval), IDVUpsellContainer (upval)
                return React.createElement(IDVUpsellContainer, (useNavigation().getParam("extraProps")))
            end
        end),
        navigationOptions = {transparent = true, overlayEnabled = true},
    },
}
local v5 = {
    SubscriptionUpsell = {
        screen = function(a1)
            -- Line: 136
            -- upvalues: React (val), RobloxSubscriptionPurchaseApp (val), RobloxSubscriptionFlowCompleteReason (val)
            -- upvalues: SurfaceName (val)
            local extraProps = a1.navigation.getParam("extraProps")

            if not extraProps then
                extraProps = {}
            end

            local useEffect = React.useEffect
            local v1 = {
                extraProps.analyticsContext,
                extraProps.onCancel,
                extraProps.onFailure,
                extraProps.onSuccess,
                extraProps.purchaseUIOptions,
                extraProps.surfaceContext,
                extraProps.surfaceName,
            }

            useEffect(
                function()
                    -- Line: 152
                    -- upvalues: RobloxSubscriptionPurchaseApp (upval), extraProps (val)
                    -- upvalues: RobloxSubscriptionFlowCompleteReason (upval), SurfaceName (upval)
                    local u30 = RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
                        extraProps.purchaseUIOptions,
                        {
                            onFlowComplete = function(a1)
                                -- Line: 156
                                -- upvalues: RobloxSubscriptionFlowCompleteReason (upval), extraProps (upval)
                                if a1 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded then
                                    if not extraProps.onSuccess then
                                        return
                                    end

                                    extraProps.onSuccess()

                                    return
                                end

                                if a1 ~= RobloxSubscriptionFlowCompleteReason.UpsellPurchaseFailed then
                                    if extraProps.onCancel then
                                        extraProps.onCancel()
                                    end

                                    return
                                end

                                if extraProps.onFailure then
                                    extraProps.onFailure()
                                    return
                                end

                                if not extraProps.onCancel then
                                    return
                                end

                                extraProps.onCancel()
                            end,
                        },
                        nil,
                        extraProps.surfaceName or SurfaceName.Unspecified,
                        extraProps.surfaceContext or RobloxSubscriptionPurchaseApp.SurfaceContext.Unspecified,
                        nil,
                        extraProps.analyticsContext
                    )
                    return function() -- Line: 186; upvalues: u30 (val)
                        if u30 then
                            u30()
                        end
                    end
                end,
                v1
            )

            return React.createElement(
                React.Fragment,
                {}
            )
        end,
        navigationOptions = {transparent = true, overlayEnabled = false},
    },
}
local v6 = {
    AccountSettingsUpsell = {
        screen = createLazyComponent(function()
            -- Line: 214
            -- upvalues: useNavigation (val), React (val), AccountSettingsUpsell (val)
            return function()
                -- Line: 215
                -- upvalues: useNavigation (upval), React (upval), AccountSettingsUpsell (upval)
                return React.createElement(AccountSettingsUpsell, (useNavigation().getParam("extraProps")))
            end
        end),
        navigationOptions = {transparent = true, overlayEnabled = true},
    },
}
local v7 = {
    VPCUpsell = {
        screen = createLazyComponent(function()
            -- Line: 229
            -- upvalues: useNavigation (val), React (val), VPCUpsellContainer (val)
            return function() -- Line: 230; upvalues: useNavigation (upval), React (upval), VPCUpsellContainer (upval)
                return React.createElement(VPCUpsellContainer, (useNavigation().getParam("extraProps")))
            end
        end),
        navigationOptions = {transparent = true, overlayEnabled = true},
    },
}
local v8 = {}
v8[AppScreens.GenericWebPage] = {
    screen = function() -- Line: 245; upvalues: useNavigation (val), WebViewServiceWrapper (val)
        local u1 = useNavigation()
        local detail = u1.getParam("detail")
        local extraProps = u1.getParam("extraProps")

        WebViewServiceWrapper.new({
            url = detail,
            title = extraProps.title or "",
            closeCallback = function() -- Line: 252; upvalues: u1 (val), extraProps (val)
                u1.pop()

                if extraProps.onClose then
                    extraProps.onClose()
                end
            end,
        }):open()
    end,
    navigationOptions = {transparent = true, overlayEnabled = true},
}
v1[1] = v2
v1[2] = v3
v1[3] = v4
v1[4] = v5
v1[5] = v6
v1[6] = v7
v1[7] = v8

return (RoactNavigation.createAppContainer(
    (createRobloxStackNavigator(
        v1,
        {
            initialRouteName = "Wizard",
            transitionConfig = function() -- Line: 272
                return {transitionSpec = {frequency = 100000, dampingRatio = 1}}
            end,
        }
    ))
))