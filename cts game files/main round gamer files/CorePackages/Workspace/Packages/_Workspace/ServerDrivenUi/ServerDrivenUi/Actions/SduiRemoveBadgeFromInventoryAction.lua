-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiRemoveBadgeFromInventoryAction
-- Decompile time: 9.89 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local DataHydration = require(Parent.DataHydration)
local localizeStrings = (require(Parent.Localization)).localizeStrings

return function(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: SduiErrorType (val), SduiActionType (val), localizeStrings (val), SetCentralOverlay (val)
    -- upvalues: CentralOverlayType (val), DataHydration (val), CloseCentralOverlay (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing action params", name = SduiActionType.RemoveBadgeFromInventory},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    if actionParams.assetId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParam: assetId",
                name = SduiActionType.RemoveBadgeFromInventory,
            },
            a3.appPage
        )
        return
    end

    local assetId = actionParams.assetId
    local v1 = localizeStrings(
        a3.dependencies.localization,
        {
            RemoveBadgeTitle = "Feature.Item.Label.DeleteItemUndercase",
            RemoveBadgeBody = "Feature.Item.Label.DeleteFromInventoryConfirmUndercaseDelete",
        }
    )
    local dispatch = a3.dependencies.dispatch

    dispatch(
        SetCentralOverlay(
            CentralOverlayType.ConfirmationDialog,
            {
                disablePortal = false,
                title = v1.RemoveBadgeTitle,
                body = v1.RemoveBadgeBody,
                onConfirm = function()
                    -- Line: 53
                    -- upvalues: DataHydration (upval), assetId (val), dispatch (val), CloseCentralOverlay (upval)
                    DataHydration.Badges.getBadgeInfoStore(false).removeBadge((tostring(assetId)))
                    dispatch(CloseCentralOverlay())
                end,
                onCancel = function() -- Line: 58; upvalues: dispatch (val), CloseCentralOverlay (upval)
                    dispatch(CloseCentralOverlay())
                end,
            }
        )
    )
end