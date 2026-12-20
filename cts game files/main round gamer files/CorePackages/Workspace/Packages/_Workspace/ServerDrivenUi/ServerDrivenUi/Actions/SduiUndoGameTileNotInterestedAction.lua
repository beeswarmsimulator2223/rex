-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiUndoGameTileNotInterestedAction
-- Decompile time: 10.17 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local GameTile = require(Parent.GameTile)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getGameTileHiddenStore = GameTile.getGameTileHiddenStore
local undoGameNotInterested = GameTile.undoGameNotInterested

local function reportInvalidParam(a1, a2, a3)
    -- Line: 16
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.UndoGameTileNotInterested, message = a2, propName = a3},
        a1.appPage
    )
end

return function(a1, a2, a3)
    -- Line: 24
    -- upvalues: SduiErrorType (val), SduiActionType (val), undoGameNotInterested (val), getGameTileHiddenStore (val)
    local actionParams

    if (if not a1 then nil else a1.actionParams) == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.UndoGameTileNotInterested},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if typeof(universeId) == "string" and universeId ~= "" then
        local collectionId = actionParams.collectionId

        if typeof(collectionId) == "string" and collectionId ~= "" then
            undoGameNotInterested({
                appPage = a3.appPage,
                collectionId = collectionId,
                dispatch = a3.dependencies.dispatch,
                networking = a3.dependencies.networking,
                setGameHidden = getGameTileHiddenStore(collectionId).setGameHidden,
                universeId = universeId,
            })
            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing or invalid actionParam: collectionId",
                propName = "collectionId",
                name = SduiActionType.UndoGameTileNotInterested,
            },
            a3.appPage
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing or invalid actionParam: universeId",
            propName = "universeId",
            name = SduiActionType.UndoGameTileNotInterested,
        },
        a3.appPage
    )
end