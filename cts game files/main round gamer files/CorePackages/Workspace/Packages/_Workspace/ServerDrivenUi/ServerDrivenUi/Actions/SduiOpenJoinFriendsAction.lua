-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenJoinFriendsAction
-- Decompile time: 13.11 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(a1, a2, a3, a4)
    -- Line: 15
    -- upvalues: SduiErrorType (val), SduiActionType (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenJoinFriends},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local placeId = actionParams.placeId

    if placeId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "placeId",
                name = SduiActionType.OpenJoinFriends,
                message = ("Missing placeId: %*"):format(placeId),
            },
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if universeId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "universeId",
                name = SduiActionType.OpenJoinFriends,
                message = ("Missing universeId: %*"):format(universeId),
            },
            a3.appPage
        )
        return
    end

    if not a4 then
        a3.dependencies.logger.reportError(
            SduiErrorType.FailedToExecuteAction,
            {
                message = "Failed to execute -- missing guiObject anchor",
                name = SduiActionType.OpenJoinFriends,
            },
            a3.appPage
        )
        return
    end

    local AbsoluteSize = a4.AbsoluteSize
    local AbsolutePosition = a4.AbsolutePosition

    a3.dependencies.dispatch(
        SetCentralOverlay(
            CentralOverlayType.PlacesList,
            {
                game = {placeId = tostring(placeId), universeId = tostring(universeId)},
                anchorSpaceSize = AbsoluteSize,
                anchorSpacePosition = AbsolutePosition,
            }
        )
    )
end