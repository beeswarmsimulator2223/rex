-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Components.AdMenu
-- Decompile time: 3.23 ms

local Parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Menu = Foundation.Menu
local View = Foundation.View
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization
local u28 = {
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
}

return {
    Menu = function(a1)
        -- Line: 46
        -- upvalues: useLocalization (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), React (val)
        -- upvalues: Menu (val), u28 (val), InputSize (val)
        -- types: a1: table
        local v1 = useLocalization({WhyThisAd = "CoreScripts.Ads.Label.WhyThisAd", ReportAd = "CoreScripts.Ads.Label.ReportAd"})
        local v2 = useFocusRoot({
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
            isFocusable = a1.isOpen,
        })
        local v3 = table.clone(
            a1.leadingItems or {}
        )

        table.insert(
            v3,
            {id = "WhyThisAd", icon = "circle-i", text = v1.WhyThisAd}
        )

        table.insert(
            v3,
            {id = "ReportAd", icon = "flag", text = v1.ReportAd}
        )

        return React.createElement(
            Menu,
            {
                LayoutOrder = a1.LayoutOrder,
                ref = v2,
                selectionGroup = u28,
                isOpen = a1.isOpen,
                items = v3,
                size = InputSize.Large,
                side = a1.side,
                align = a1.align,
                onPressedOutside = a1.onClose,
                onActivated = function(a1_2) -- Line: 71; upvalues: a1 (val)
                    if a1_2 ~= "WhyThisAd" and a1_2 ~= "ReportAd" then
                        if typeof(a1_2) == "string" and a1.onLeadingItemActivated then
                            a1.onLeadingItemActivated(a1_2)
                        end

                        return
                    end

                    a1.onOpenOverlay(a1_2)
                end,
            },
            a1.children
        )
    end,
    Backdrop = function(a1) -- Line: 84; upvalues: React (val), View (val), StateLayerAffordance (val); types: a1: table
        return React.createElement(
            View,
            {
                tag = "size-full",
                ZIndex = 4,
                testId = a1.testId,
                onActivated = a1.onClose,
                stateLayer = {affordance = StateLayerAffordance.None},
                selection = {Selectable = false},
            }
        )
    end,
}