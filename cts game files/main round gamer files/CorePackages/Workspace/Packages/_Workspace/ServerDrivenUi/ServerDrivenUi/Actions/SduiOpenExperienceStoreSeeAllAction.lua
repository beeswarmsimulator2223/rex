-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenExperienceStoreSeeAllAction
-- Decompile time: 1.34 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local navigateToDevStoreSeeAll = require(Parent.ExperienceStoreServerDrivenUi).navigateToDevStoreSeeAll
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: SduiErrorType (val), SduiActionType (val), navigateToDevStoreSeeAll (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenExperienceStoreSeeAll},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if typeof(universeId) == "string" and universeId ~= "" then
        navigateToDevStoreSeeAll(a3.dependencies.getNavigation(), universeId)
        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "universeId",
            name = SduiActionType.OpenExperienceStoreSeeAll,
            message = ("Invalid or missing universeId: %*"):format((tostring(universeId))),
        },
        a3.appPage
    )
end