-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.InventorySearchTopBar.useInventorySearchTopBarViewModel
-- Decompile time: 3.44 ms

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local useAvatarEditorStores = require(AvatarExperienceSlotBasedEditor.Context.useAvatarEditorStores)
local InventorySearchEntryPointEnum = require(Parent.AvatarExperienceSearch).Enums.InventorySearchEntryPointEnum
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local MarketplaceUnifiedAction = AvatarExperienceAnalytics.UnifiedEventLogEnums.MarketplaceUnifiedAction
local INVENTORY_SEARCH_TOP_BAR = AvatarExperienceAnalytics.Enums.UnifiedLoggingElementNameEnums.INVENTORY_SEARCH_TOP_BAR
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local FFlagAXInventorySearchUnifiedLogging = require(Parent.AvatarExperienceFlags).FFlagAXInventorySearchUnifiedLogging
local useInventorySearchQuery = require(AvatarExperienceSlotBasedEditor.Hooks.useInventorySearchQuery)

require(script.Parent.InventorySearchTopBarView)

return function()
    -- Line: 23
    -- upvalues: useAvatarEditorStores (val), useInventorySearchQuery (val), useNavigation (val), React (val)
    -- upvalues: AvatarScreen (val), FFlagAXInventorySearchUnifiedLogging (val), InventorySearchEntryPointEnum (val)
    -- upvalues: sendUnifiedEventLog (val), MarketplaceUnifiedAction (val), INVENTORY_SEARCH_TOP_BAR (val)
    -- upvalues: UnifiedLoggingSurface (val)
    local inventorySearchStore = useAvatarEditorStores().inventorySearchStore
    local v1 = useInventorySearchQuery()
    local u6 = useNavigation()
    local v2 = React.useRef(nil)
    local v3 = {inventorySearchStore, u6}
    local v4 = React.useCallback(
        function(a1)
            -- Line: 29
            -- upvalues: inventorySearchStore (val), u6 (val), AvatarScreen (upval)
            -- upvalues: FFlagAXInventorySearchUnifiedLogging (upval), InventorySearchEntryPointEnum (upval)
            -- types: a1: userdata
            a1:ReleaseFocus()

            if inventorySearchStore and inventorySearchStore.getQuery(false) ~= "" then
                u6.navigate(
                    AvatarScreen.InventorySearchLanding,
                    if not FFlagAXInventorySearchUnifiedLogging then
                        nil
                    else
                        {entryPoint = InventorySearchEntryPointEnum.SearchBar}
                )
            end
        end,
        v3
    )
    local v5 = {inventorySearchStore, u6}
    local v6 = {inventorySearchStore}

    return {
        query = v1,
        searchBarRef = v2,
        onFocus = v4,
        onClear = React.useCallback(
            function()
                -- Line: 42
                -- upvalues: inventorySearchStore (val), u6 (val), AvatarScreen (upval)
                -- upvalues: FFlagAXInventorySearchUnifiedLogging (upval), InventorySearchEntryPointEnum (upval)
                if inventorySearchStore then
                    inventorySearchStore.clearQuery()
                end

                u6.navigate(
                    AvatarScreen.InventorySearchLanding,
                    if not FFlagAXInventorySearchUnifiedLogging then
                        nil
                    else
                        {entryPoint = InventorySearchEntryPointEnum.ClearButton}
                )
            end,
            v5
        ),
        onCancel = React.useCallback(
            function()
                -- Line: 54
                -- upvalues: inventorySearchStore (val), FFlagAXInventorySearchUnifiedLogging (upval)
                -- upvalues: sendUnifiedEventLog (upval), MarketplaceUnifiedAction (upval)
                -- upvalues: INVENTORY_SEARCH_TOP_BAR (upval), UnifiedLoggingSurface (upval)
                if inventorySearchStore then
                    inventorySearchStore.clearQuery()
                end

                if FFlagAXInventorySearchUnifiedLogging then
                    sendUnifiedEventLog({
                        action = MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                        elementName = INVENTORY_SEARCH_TOP_BAR.CANCEL_BUTTON,
                        surface = UnifiedLoggingSurface.CUSTOMIZE,
                    })
                end
            end,
            v6
        ),
    }
end