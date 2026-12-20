-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.CTAButton
-- Decompile time: 17.34 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent

require(ProfilePlatform.Components.CTARow.Types)

local Enums = require(ProfilePlatform.Common.Enums)
local FFlagProfileTradeItemsExposureLogging = require(ProfilePlatform.Flags.FFlagProfileTradeItemsExposureLogging)
local FFlagProfileTradeItemsImpressionLogging = require(ProfilePlatform.Flags.FFlagProfileTradeItemsImpressionLogging)
local useTradeItemsExposureLogger = require(ProfilePlatform.Hooks.useTradeItemsExposureLogger)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local contextualMenuContainsAction = require(ProfilePlatform.Utils.contextualMenuContainsAction)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local FFlagProfileGamepadPrimaryActionFocus = require(ProfilePlatform.Flags.FFlagProfileGamepadPrimaryActionFocus)
local React = require(Parent.React)
local useComposedRef = require(Parent.ReactUtils).useComposedRef

require(Parent.ReactFocusNavigation)

local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local ContextualMenu = require(ProfilePlatform.Components.CTARow.ContextualMenu)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior

return function(a1)
    -- Line: 50
    -- upvalues: React (val), FFlagProfileTradeItemsExposureLogging (val), useTradeItemsExposureLogger (val)
    -- upvalues: FFlagProfileTradeItemsImpressionLogging (val), useProfileAnalyticsContext (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), useAppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), FFlagProfileGamepadPrimaryActionFocus (val)
    -- upvalues: FocusNavigationUtils (val), useComposedRef (val), useProfileWrapperContext (val), Enums (val)
    -- upvalues: ButtonVariant (val), contextualMenuContainsAction (val), EventNames (val), IconButton (val)
    -- upvalues: Button (val), FillBehavior (val), View (val), ContextualMenu (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local u10 = nil

    if FFlagProfileTradeItemsExposureLogging then
        u10 = useTradeItemsExposureLogger()
    end

    local u14 = if not FFlagProfileTradeItemsImpressionLogging then nil else useProfileAnalyticsContext()
    local u21 = React.useCallback(
        function() -- Line: 58; upvalues: u5 (val)
            u5(false)
        end,
        {}
    )
    local u26 = React.useCallback(
        function() -- Line: 62; upvalues: u5 (val)
            u5(function(a1) -- Line: 63
                return not a1
            end)
        end,
        {}
    )
    local v1 = {u21}
    local v2 = useAppFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        customEventHandlers = React.useMemo(
            function() -- Line: 68; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u21 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {handler = InputHandlers.onRelease(u21)}

                return v1
            end,
            v1
        ),
        isFocusable = u4,
    })
    v1 = React.useRef(nil)
    local menuItem = a1.buttonItem.menuItem
    local v3 = nil

    if FFlagProfileGamepadPrimaryActionFocus then
        local v4 = useComposedRef(v1, (FocusNavigationUtils.useFocusOnMount()))
        local v5 = useProfileWrapperContext()
        v3 = if a1.layoutOrder ~= 1 then
            v1
        else
            if menuItem.id == Enums.ProfileActions.ContextualOverflow then
                v1
            else
                if v5.headerVariant == Enums.ProfileTabVariants.MeTab then v1 else v4
    end

    local displayValue = menuItem.displayValue
    local icon = displayValue.icon
    local text = displayValue.text
    local contextualMenuItems = a1.buttonItem.contextualMenuItems
    local buttonStyle = if not a1.buttonItem.buttonStyle then
        ButtonVariant.Standard
    else
        a1.buttonItem.buttonStyle
    local u91 = contextualMenuItems

    if u91 then
        u91 = #contextualMenuItems > 0
    end

    local isDisabled = a1.buttonItem.menuItem.isDisabled
    local useCallback_3 = React.useCallback
    local v6 = {}
    local id = menuItem.id
    local onActivated = menuItem.onActivated
    v6[1] = u91
    v6[2] = u4
    v6[3] = id
    v6[4] = onActivated
    v6[5] = u26
    v6[6] = if not FFlagProfileTradeItemsExposureLogging then nil else u10
    v6[7] = if not FFlagProfileTradeItemsImpressionLogging then nil else u14
    v6[8] = if not FFlagProfileTradeItemsImpressionLogging then nil else contextualMenuItems
    local v7 = useCallback_3(
        function()
            -- Line: 105
            -- upvalues: FFlagProfileTradeItemsExposureLogging (upval), menuItem (val), Enums (upval), u4 (val)
            -- upvalues: u10 (ref), FFlagProfileTradeItemsImpressionLogging (upval)
            -- upvalues: contextualMenuContainsAction (upval), contextualMenuItems (val), u14 (val), EventNames (upval)
            -- upvalues: u91 (val), u26 (val)
            if FFlagProfileTradeItemsExposureLogging
                and menuItem.id == Enums.ProfileActions.ContextualOverflow
                and not u4 then
                u10()
            end

            if FFlagProfileTradeItemsImpressionLogging
                and menuItem.id == Enums.ProfileActions.ContextualOverflow
                and not u4
                and contextualMenuContainsAction(contextualMenuItems, Enums.ProfileActions.TradeItems) then
                u14.fireAnalyticsEvent(
                    EventNames.ContextualMenuTradeItemsImpression,
                    {buttonSurface = Enums.ButtonSurface.ContextualMenu}
                )
            end

            if not u91 then
                menuItem.onActivated()
                return
            end

            if not u4 then
                menuItem.onActivated()
            end

            u26()
        end,
        v6
    )
    local v8 = false

    if icon ~= nil then
        v8 = text == nil
    end

    return (React.createElement(
        View,
        {tag = {["auto-xy"] = v8, ["fill auto-y"] = not v8}, LayoutOrder = a1.layoutOrder},
        {
            Button = if not v8 then
                React.createElement(
                    Button,
                    {
                        text = text,
                        icon = icon,
                        onActivated = v7,
                        fillBehavior = FillBehavior.Fill,
                        variant = buttonStyle,
                        isLoading = a1.buttonItem.isLoading,
                        LayoutOrder = a1.layoutOrder,
                        ref = if not FFlagProfileGamepadPrimaryActionFocus then v1 else v3,
                        isDisabled = isDisabled,
                    }
                )
            else
                React.createElement(
                    IconButton,
                    {
                        icon = icon,
                        LayoutOrder = a1.layoutOrder,
                        onActivated = v7,
                        variant = ButtonVariant.Standard,
                        ref = if not FFlagProfileGamepadPrimaryActionFocus then v1 else v3,
                        isDisabled = isDisabled,
                    }
                ),
            ContextualMenu = if not u91 then
                nil
            else
                React.createElement(
                    ContextualMenu,
                    {
                        isOpen = u4,
                        menuItems = contextualMenuItems,
                        anchorRef = v1,
                        menuRef = v2,
                        closeMenu = u21,
                        align = a1.align,
                    }
                ),
        }
    ))
end