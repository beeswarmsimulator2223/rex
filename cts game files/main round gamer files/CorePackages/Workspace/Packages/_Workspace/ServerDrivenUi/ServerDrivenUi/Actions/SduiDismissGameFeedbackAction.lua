-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiDismissGameFeedbackAction
-- Decompile time: 2.13 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Game = (require(Parent.DataHydration)).Game
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getSduiClientPageScope = SduiCoreSystem.getSduiClientPageScope

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: SduiErrorType (val), SduiActionType (val), Game (val), getSduiClientPageScope (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.DismissGameFeedback},
            a3.appPage
        )
        return
    end

    local rootPlaceId = actionParams.rootPlaceId

    if rootPlaceId ~= nil and typeof(rootPlaceId) == "string" then
        Game.getUserVoteFeedbackMetadataStore(false).clearItem(rootPlaceId)

        if a3.configKey then
            getSduiClientPageScope(a3.configKey).set("showPlayerFeedback", false)
        end

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {message = "Missing or invalid rootPlaceId", name = SduiActionType.DismissGameFeedback},
        a3.appPage
    )
end