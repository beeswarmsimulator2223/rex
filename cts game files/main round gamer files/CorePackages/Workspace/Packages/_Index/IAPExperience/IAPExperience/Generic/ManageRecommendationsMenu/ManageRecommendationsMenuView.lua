-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.ManageRecommendationsMenu.ManageRecommendationsMenuView
-- Decompile time: 2.19 ms

local u54
local IAPExperience = script:FindFirstAncestor("IAPExperience")
local Parent = IAPExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local BuilderIcons = require(Parent.BuilderIcons)

require(Parent.ReactFocusNavigation)

local FFlagPurchasePromptVLOPUpsellMenuFocusNavigation = require(IAPExperience.Flags.FFlagPurchasePromptVLOPUpsellMenuFocusNavigation)
local FocusNavigationUtils = if not FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
    nil
else
    require(Parent.FocusNavigationUtils)
local InputHandlers = if not FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
    nil
else
    require(Parent.InputHandlers)
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

if not FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
    u54 = nil
else
    u54 = {}
    u54[Enum.KeyCode.ButtonB] = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
    u54[Enum.KeyCode.Escape] = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
end

return function(a1)
    -- Line: 50
    -- upvalues: FFlagPurchasePromptVLOPUpsellMenuFocusNavigation (val), React (val), FocusNavigationUtils (val)
    -- upvalues: InputHandlers (val), u54 (val), BuilderIcons (val), Menu (val), PopoverAlign (val), PopoverSide (val)
    -- upvalues: InputSize (val), IconButton (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = nil

    if FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then
        local onDismiss = a1.onDismiss
        local v2 = {onDismiss}
        local v3 = React.useMemo(
            function() -- Line: 54; upvalues: FocusNavigationUtils (upval), InputHandlers (upval), onDismiss (val)
                local v1 = {}
                v1[FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 57; upvalues: onDismiss (upval)
                        onDismiss()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v2
        )
        v1 = FocusNavigationUtils.useFocusRoot({
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
            isFocusable = a1.isOpen,
            eventMap = u54,
            eventHandlers = v3,
        })
    end

    return React.createElement(
        Menu,
        {
            testId = "ManageRecommendationsMenuView",
            align = PopoverAlign.End,
            items = {
                {
                    id = "manage-recommendations",
                    icon = BuilderIcons.Icon.Gear,
                    text = a1.label,
                    onActivated = a1.onItemActivated,
                },
            },
            isOpen = a1.isOpen,
            onPressedOutside = a1.onDismiss,
            side = PopoverSide.Bottom,
            size = InputSize.Medium,
            ref = if not FFlagPurchasePromptVLOPUpsellMenuFocusNavigation then nil else v1,
        },
        {
            Anchor = React.createElement(
                IconButton,
                {
                    testId = "ManageRecommendationsMenuView-trigger",
                    icon = BuilderIcons.Icon.ThreeDotsHorizontal,
                    size = InputSize.Small,
                    variant = ButtonVariant.Utility,
                    onActivated = a1.onTriggerActivated,
                    ref = a1.triggerRef,
                }
            ),
        }
    )
end