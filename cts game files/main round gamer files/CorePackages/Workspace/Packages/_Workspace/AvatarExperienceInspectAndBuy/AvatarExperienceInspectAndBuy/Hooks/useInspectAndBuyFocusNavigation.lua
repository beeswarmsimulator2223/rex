-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Hooks.useInspectAndBuyFocusNavigation
-- Decompile time: 11.82 ms

local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)

require(AvatarExperienceInspectAndBuy.Types)

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigableSurfaceRegistry = FocusNavigationUtils.FocusNavigableSurfaceRegistry
local useRegisterFocusNavigableSurface = FocusNavigableSurfaceRegistry.useRegisterFocusNavigableSurface
local useDeRegisterFocusNavigableSurface = FocusNavigableSurfaceRegistry.useDeRegisterFocusNavigableSurface
local useRegistryEntry = FocusNavigableSurfaceRegistry.useRegistryEntry
local useAutoFocus = FocusNavigationUtils.useAutoFocus
local useDescendantHasFocus = FocusNavigationUtils.useDescendantHasFocus
local useLastInputMode = FocusNavigationUtils.useLastInputMode

local function selectItemBeingPurchased(a1) -- Line: 53
    return a1.itemBeingPurchased
end

return function()
    -- Line: 57
    -- upvalues: React (val), useSelector (val), selectItemBeingPurchased (val), useRegisterFocusNavigableSurface (val)
    -- upvalues: useDeRegisterFocusNavigableSurface (val), useAutoFocus (val), useDescendantHasFocus (val)
    -- upvalues: useLastInputMode (val), useRegistryEntry (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: MarketplaceService (val), Players (val), GuiService (val)
    local u3, v1 = React.useState(nil)
    local v2, u9 = React.useState(false)
    local v3 = useSelector(selectItemBeingPurchased)
    local v4 = v3 and v3.itemId ~= nil
    local u18 = useRegisterFocusNavigableSurface()
    local u20 = useDeRegisterFocusNavigableSurface()
    local u26 = useAutoFocus(
        {u3},
        0.1
    )
    local v5 = useDescendantHasFocus(u3)
    local v6 = useLastInputMode() == "Focus"
    local u38 = v4 or v2
    local v7 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.PopUp) ~= nil
    local v8 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.ContextualMenu) ~= nil
    local v9 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.ModerationOverlay) ~= nil
    local v10 = v7 or v8 or v9

    React.useEffect(
        function() -- Line: 92; upvalues: MarketplaceService (upval), Players (upval), u9 (val)
            local u5 = MarketplaceService.PromptBulkPurchaseRequested:Connect(function(a1)
                -- Line: 93
                -- upvalues: Players (upval), u9 (upval)
                -- types: a1: userdata
                if a1 == Players.LocalPlayer then
                    u9(true)
                end
            end)
            local u11 = MarketplaceService.PromptBulkPurchaseFinished:Connect(function(a1)
                -- Line: 98
                -- upvalues: Players (upval), u9 (upval)
                -- types: a1: userdata
                if a1 == Players.LocalPlayer then
                    u9(false)
                end
            end)

            return function() -- Line: 104; upvalues: u5 (val), u11 (val)
                u5:Disconnect()
                u11:Disconnect()
            end
        end,
        {}
    )

    local v11 = {u3, u38, u20, u18}
    React.useEffect(
        function()
            -- Line: 111
            -- upvalues: u38 (val), u20 (val), FocusNavigableSurfaceIdentifierEnum (upval), u3 (val), GuiService (upval)
            -- upvalues: u18 (val)
            if u38 then
                u20(FocusNavigableSurfaceIdentifierEnum.CentralOverlay, u3)
                GuiService:RemoveSelectionGroup("InspectAndBuyApp")

                return function() -- Line: 117
                end
            end

            if not u3 then
                u20(FocusNavigableSurfaceIdentifierEnum.CentralOverlay, u3)
                GuiService:RemoveSelectionGroup("InspectAndBuyApp")

                GuiService.SelectedCoreObject = nil
            else
                u18(FocusNavigableSurfaceIdentifierEnum.CentralOverlay, u3)
                GuiService:AddSelectionParent("InspectAndBuyApp", u3)
            end

            return function()
                -- Line: 129
                -- upvalues: u20 (upval), FocusNavigableSurfaceIdentifierEnum (upval), u3 (upval), GuiService (upval)
                u20(FocusNavigableSurfaceIdentifierEnum.CentralOverlay, u3)
                GuiService:RemoveSelectionGroup("InspectAndBuyApp")

                GuiService.SelectedCoreObject = nil
            end
        end,
        v11
    )

    local u120 = v6

    if u120 then
        u120 = u3

        if u120 then
            u120 = not v5

            if u120 then
                u120 = not u38

                if u120 then
                    u120 = not v10
                end
            end
        end
    end

    local v12 = {u120, u26}
    React.useEffect(
        function() -- Line: 143; upvalues: u120 (val), u26 (val)
            local u4 = nil

            if u120 then
                u4 = u26()
            end

            return function() -- Line: 148; upvalues: u4 (ref)
                if u4 then
                    u4.cancel()
                end
            end
        end,
        v12
    )

    return {
        setFocusRef = v1,
        focusNavigationProps = {
            SelectionGroup = true,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
        },
    }
end