-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenGameInviteAction
-- Decompile time: 3.79 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local GameInvite = require(Parent.GameInvite)
local GameInviteModalManager = GameInvite.GameInviteModalManager
local GameInviteAnalyticsManager = GameInvite.GameInviteAnalyticsManager

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: SduiErrorType (val), SduiActionType (val), GameInviteAnalyticsManager (val)
    -- upvalues: GameInviteModalManager (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenGameInvite},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local universeId = actionParams.universeId
    local rootPlaceId = actionParams.rootPlaceId
    local trigger = actionParams.trigger
    local buttonName = actionParams.buttonName

    if typeof(rootPlaceId) == "string" and rootPlaceId ~= "" then
        if typeof(trigger) == "string" and trigger ~= "" then
            if typeof(buttonName) == "string" and buttonName ~= "" then
                GameInviteAnalyticsManager:withButtonName(buttonName)
                GameInviteAnalyticsManager:inputShareGameEntryPoint(rootPlaceId, universeId)
            end

            GameInviteModalManager:openModal({trigger = trigger, rootPlaceId = rootPlaceId, universeId = universeId})

            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "trigger",
                name = SduiActionType.OpenGameInvite,
                message = ("Invalid or missing trigger: %*"):format(trigger),
            },
            a3.appPage
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "rootPlaceId",
            name = SduiActionType.OpenGameInvite,
            message = ("Invalid or missing rootPlaceId: %*"):format(rootPlaceId),
        },
        a3.appPage
    )
end