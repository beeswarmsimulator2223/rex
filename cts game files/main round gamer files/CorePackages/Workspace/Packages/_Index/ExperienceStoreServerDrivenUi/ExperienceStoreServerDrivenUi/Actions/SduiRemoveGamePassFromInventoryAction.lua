-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Actions.SduiRemoveGamePassFromInventoryAction
-- Decompile time: 6.53 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local CentralOverlay = require(Parent.CentralOverlay)
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local DataHydration = require(Parent.DataHydration)
local Foundation = require(Parent.Foundation)
local localizeStrings = require(Parent.Localization).localizeStrings
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local Signals = require(Parent.Signals)
local getSduiPageEntrySnackbarStore = require(Parent.SduiSharedUtilities).getSduiPageEntrySnackbarStore
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local FFlagGameItemDetailsHideErrorSnackbarIcon = require(ExperienceStoreServerDrivenUi.Flags.FFlagGameItemDetailsHideErrorSnackbarIcon)
local u44 = {}

local function showSnackbarIfRevokeFails(a1, a2)
    -- Line: 30
    -- upvalues: DataHydration (val), u44 (val), Signals (val), getSduiPageEntrySnackbarStore (val)
    -- upvalues: FFlagGameItemDetailsHideErrorSnackbarIcon (val), Foundation (val), SduiErrorType (val)
    -- upvalues: SduiActionType (val)
    -- types: a1: string
    local u9 = DataHydration.Game.getGamePassStore(false).revokeOwnership(a1)
    local u10 = {}
    local u11 = false

    local function stopWatching() -- Line: 35; upvalues: u11 (ref), u44 (upval), u10 (val)
        u11 = true
        local v1 = u44[u10]
        u44[u10] = nil

        if v1 then
            v1()
        end
    end

    local v1 = Signals.createEffect(function(a1)
        -- Line: 44
        -- upvalues: u9 (val), u11 (ref), u44 (upval), u10 (val), a2 (val), getSduiPageEntrySnackbarStore (upval)
        -- upvalues: FFlagGameItemDetailsHideErrorSnackbarIcon (upval), Foundation (upval), SduiErrorType (upval)
        -- upvalues: SduiActionType (upval)
        local v1 = u9(a1)

        if v1 == nil then
            return
        end

        u11 = true
        local v2 = u44[u10]
        u44[u10] = nil

        if v2 then
            v2()
        end

        local configKey = a2.configKey

        if v1.type == "error" and configKey then
            local success, err = pcall(function()
                -- Line: 55
                -- upvalues: getSduiPageEntrySnackbarStore (upval), configKey (val), a2 (upval)
                -- upvalues: FFlagGameItemDetailsHideErrorSnackbarIcon (upval), Foundation (upval)
                getSduiPageEntrySnackbarStore().show(
                    configKey,
                    {
                        title = a2.dependencies.localization:Format("Feature.Item.Message.ItemNotDeleted"),
                        icon = if not FFlagGameItemDetailsHideErrorSnackbarIcon then
                            Foundation.Enums.IconName.X
                        else
                            nil,
                    }
                )
            end)

            if not success then
                a2.dependencies.logger.reportError(
                    SduiErrorType.FailedToExecuteAction,
                    {
                        name = SduiActionType.RemoveGamePassFromInventory,
                        message = tostring(err),
                    },
                    a2.appPage
                )
            end
        end
    end)

    if not u11 then
        u44[u10] = v1
    else
        v1()
    end
end

return function(a1, a2, a3)
    -- Line: 76
    -- upvalues: SduiErrorType (val), SduiActionType (val), localizeStrings (val), SetCentralOverlay (val)
    -- upvalues: CentralOverlayType (val), Foundation (val), showSnackbarIfRevokeFails (val), CloseCentralOverlay (val)
    local actionParams = a1 and a1.actionParams

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.RemoveGamePassFromInventory},
            a3.appPage
        )
        return
    end

    local gamePassId = actionParams.gamePassId

    if gamePassId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing gamePassId", name = SduiActionType.RemoveGamePassFromInventory},
            a3.appPage
        )
        return
    end

    local v1 = localizeStrings(
        a3.dependencies.localization,
        {
            title = "Feature.Item.Label.DeleteThisItem",
            body = "Feature.Item.Label.DeleteFromInventoryPermanently",
            confirmButtonText = "Feature.Catalog.Action.Delete",
        }
    )
    local dispatch = a3.dependencies.dispatch

    dispatch(
        SetCentralOverlay(
            CentralOverlayType.ConfirmationDialog,
            {
                disablePortal = false,
                showCloseButton = true,
                title = v1.title,
                body = v1.body,
                confirmButtonText = v1.confirmButtonText,
                confirmButtonVariant = Foundation.Enums.ButtonVariant.Alert,
                onConfirm = function()
                    -- Line: 114
                    -- upvalues: showSnackbarIfRevokeFails (upval), gamePassId (val), a3 (val), dispatch (val)
                    -- upvalues: CloseCentralOverlay (upval)
                    showSnackbarIfRevokeFails(tostring(gamePassId), a3)
                    dispatch(CloseCentralOverlay())
                end,
                onCancel = function() -- Line: 118; upvalues: dispatch (val), CloseCentralOverlay (upval)
                    dispatch(CloseCentralOverlay())
                end,
            }
        )
    )
end