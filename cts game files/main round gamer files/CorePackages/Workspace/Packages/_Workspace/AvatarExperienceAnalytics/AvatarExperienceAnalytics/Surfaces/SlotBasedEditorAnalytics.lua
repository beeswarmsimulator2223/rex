-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Surfaces.SlotBasedEditorAnalytics
-- Decompile time: 13.19 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local AnalyticsService = require(AvatarExperienceAnalytics.AnalyticsService)
local ImpressionEnums = require(AvatarExperienceAnalytics.Enums.ImpressionEnums)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXExtendUndoRedoTracking = AvatarExperienceFlags.FFlagAXExtendUndoRedoTracking
local FFlagAXResetAvatarButton = AvatarExperienceFlags.FFlagAXResetAvatarButton
local AvatarScreen = (require(Parent.AvatarExperienceNavigation)).Enums.AvatarScreen

function mapAvatarScreenToSurface(a1)
    -- Line: 101
    -- upvalues: ImpressionEnums (val), AvatarScreen (val)
    -- types: a1: string
    local HOMEPAGE = ImpressionEnums.MarketplaceSurfaceType.HOMEPAGE

    if a1 == AvatarScreen.Catalog then
        return ImpressionEnums.MarketplaceSurfaceType.HOMEPAGE
    end

    if a1 == AvatarScreen.CatalogSearch then
        return ImpressionEnums.MarketplaceSurfaceType.SEARCH
    end

    if a1 == AvatarScreen.AvatarEditor then
        HOMEPAGE = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY
    end

    return HOMEPAGE
end

return {
    trackSlotClick = function(a1) -- Line: 16; upvalues: ImpressionEnums (val), AnalyticsService (val); types: a1: table
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                subcategory = a1.editorSubcategory,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackSaveClick = function() -- Line: 27; upvalues: ImpressionEnums (val), AnalyticsService (val)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                group = "SaveAvatarButton",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackControlBarClick = function(a1) -- Line: 72; upvalues: ImpressionEnums (val), AnalyticsService (val); types: a1: string
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                group = ("ControlBar_%*"):format(a1),
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackAdvancedCustomizationControlBarClick = function(a1) -- Line: 81; upvalues: ImpressionEnums (val), AnalyticsService (val); types: a1: string
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                group = ("ControlBar_AdvancedCustomization_%*"):format(a1),
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackAdvancedCustomizationControlBarClickFromSurface = function(a1, a2)
        -- Line: 90
        -- upvalues: ImpressionEnums (val), AnalyticsService (val)
        -- types: a1: string, a2: string
        local v1 = mapAvatarScreenToSurface(a2)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                group = ("ControlBar_AdvancedCustomization_%*"):format(a1),
                surface = v1,
            }
        )
    end,
    trackSaveBlockPromptLeaveClick = function() -- Line: 54; upvalues: ImpressionEnums (val), AnalyticsService (val)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                group = "SaveAvatarBlockPrompt_Leave",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackSaveBlockPromptSaveClick = function() -- Line: 63; upvalues: ImpressionEnums (val), AnalyticsService (val)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                group = "SaveAvatarBlockPrompt_Save",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackUndoRedoClick = function(a1, a2)
        -- Line: 113
        -- upvalues: FFlagAXExtendUndoRedoTracking (val), ImpressionEnums (val), AnalyticsService (val)
        -- types: a1: boolean, a2: string?
        local MARKETPLACE_USER_INVENTORY = if not FFlagAXExtendUndoRedoTracking then
            ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY
        else
            if not a2 then
                ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY
            else
                mapAvatarScreenToSurface(a2)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                group = ("UndoRedo_%*"):format(if not a1 then "Redo" else "Undo"),
                surface = if not FFlagAXExtendUndoRedoTracking then
                    ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY
                else
                    MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackSlotsCustomizeFtuxPrompt = function() -- Line: 36; upvalues: ImpressionEnums (val), AnalyticsService (val)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                group = "SlotsCustomizeFtuxPrompt",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackSlotsAvatarSwitcherFtuxPrompt = function() -- Line: 45; upvalues: ImpressionEnums (val), AnalyticsService (val)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                group = "SlotsAvatarSwitcherFtuxPrompt",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackAddNewAvatarClick = function() -- Line: 162; upvalues: ImpressionEnums (val), AnalyticsService (val)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                group = "AvatarSwitcher_AddNewAvatar",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackUpdateAvatarClick = function() -- Line: 171; upvalues: ImpressionEnums (val), AnalyticsService (val)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                group = "AvatarSwitcher_UpdateAvatar",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackManageAvatarsClick = function() -- Line: 180; upvalues: ImpressionEnums (val), AnalyticsService (val)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                group = "AvatarSwitcher_ManageAvatars",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackDeleteAvatarAttemptClick = function(a1) -- Line: 189; upvalues: ImpressionEnums (val), AnalyticsService (val); types: a1: boolean
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                group = if not a1 then
                    "AvatarSwitcher_DeleteAvatar_Attempt_Single"
                else
                    "AvatarSwitcher_DeleteAvatar_Attempt_Mass",
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackDeleteAvatarConfirm = function() -- Line: 201; upvalues: ImpressionEnums (val), AnalyticsService (val)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                group = "AvatarSwitcher_DeleteAvatar_Confirm",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackSettingsTileClick = function() -- Line: 210; upvalues: ImpressionEnums (val), AnalyticsService (val)
        AnalyticsService.EventStream:sendTelemetryEvent(
            "SlotBasedEditor",
            "marketplaceOrganicFELog",
            {
                group = "AvatarSwitcher_SettingsTile",
                actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                surface = ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
            }
        )
    end,
    trackUndoHistoryCount = if not FFlagAXExtendUndoRedoTracking then
        nil
    else
        function(a1, a2)
            -- Line: 129
            -- upvalues: ImpressionEnums (val), AnalyticsService (val)
            -- types: a1: string, a2: number
            local v1 = mapAvatarScreenToSurface(a1)
            AnalyticsService.EventStream:sendTelemetryEvent(
                "SlotBasedEditor",
                "marketplaceOrganicFELog",
                {
                    actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                    group = ("UndoRedo_history_count_%*"):format(a2),
                    surface = v1,
                }
            )
        end,
    trackAvatarRemoveAllClick = if not FFlagAXResetAvatarButton then
        nil
    else
        function(a1) -- Line: 151; upvalues: ImpressionEnums (val), AnalyticsService (val); types: a1: string
            AnalyticsService.EventStream:sendTelemetryEvent(
                "SlotBasedEditor",
                "marketplaceOrganicFELog",
                {
                    group = "AvatarRemoveAll",
                    actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                    surface = mapAvatarScreenToSurface(a1),
                }
            )
        end,
    trackAvatarRestoreClick = if not FFlagAXResetAvatarButton then
        nil
    else
        function(a1) -- Line: 140; upvalues: ImpressionEnums (val), AnalyticsService (val); types: a1: string
            AnalyticsService.EventStream:sendTelemetryEvent(
                "SlotBasedEditor",
                "marketplaceOrganicFELog",
                {
                    group = "AvatarRestoreSaved",
                    actionType = ImpressionEnums.ActionType.UI_BUTTON_CLICK,
                    surface = mapAvatarScreenToSurface(a1),
                }
            )
        end,
}