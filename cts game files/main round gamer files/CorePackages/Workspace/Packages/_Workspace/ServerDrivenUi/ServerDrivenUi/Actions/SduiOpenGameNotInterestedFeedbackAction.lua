-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenGameNotInterestedFeedbackAction
-- Decompile time: 3.45 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local GameTile = require(Parent.GameTile)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getGameTileHiddenStore = GameTile.getGameTileHiddenStore
local FFlagLuaAppNotInterestedTileFeedbackButton = (require(Parent.SharedFlags)).FFlagLuaAppNotInterestedTileFeedbackButton

local function reportInvalidParam(a1, a2, a3)
    -- Line: 18
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.OpenGameNotInterestedFeedback, message = a2, propName = a3},
        a1.appPage
    )
end

return function(a1, a2, a3)
    -- Line: 26
    -- upvalues: SduiErrorType (val), SduiActionType (val), FFlagLuaAppNotInterestedTileFeedbackButton (val)
    -- upvalues: getGameTileHiddenStore (val)
    local actionParams

    if (if not a1 then nil else a1.actionParams) == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParams",
                name = SduiActionType.OpenGameNotInterestedFeedback,
            },
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if typeof(universeId) == "string" and universeId ~= "" then
        local collectionId = actionParams.collectionId

        if typeof(collectionId) == "string" and collectionId ~= "" then
            if FFlagLuaAppNotInterestedTileFeedbackButton then
                local v1 = getGameTileHiddenStore(collectionId)
                local v2 = v1.getHiddenGames(false)[universeId] == true
                local v3 = v1.getFeedbackOpeners(false)[universeId]

                if v2 and v3 then
                    v3()
                end
            end

            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing or invalid actionParam: collectionId",
                propName = "collectionId",
                name = SduiActionType.OpenGameNotInterestedFeedback,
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
            name = SduiActionType.OpenGameNotInterestedFeedback,
        },
        a3.appPage
    )
end