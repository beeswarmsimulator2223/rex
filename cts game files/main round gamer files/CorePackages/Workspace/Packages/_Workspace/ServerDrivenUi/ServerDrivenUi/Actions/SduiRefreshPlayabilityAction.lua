-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiRefreshPlayabilityAction
-- Decompile time: 2.23 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local FetchGamePlayabilityAndProductInfo = require(Parent.GameDetailRodux).FetchGamePlayabilityAndProductInfo
local GamePlayButton = require(Parent.GamePlayButton)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: SduiErrorType (val), SduiActionType (val), GamePlayButton (val)
    -- upvalues: FetchGamePlayabilityAndProductInfo (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.RefreshPlayability},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if universeId == nil or GamePlayButton.Flags.GetFFlagLuaAppFetchPlayabilityKillSwitch() then
        return
    end

    local networking = a3.dependencies.networking

    if networking == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.GetNilDependencies,
            {
                message = "RefreshPlayability requires networking dependency",
                name = SduiActionType.RefreshPlayability,
            },
            a3.appPage
        )
        return
    end

    a3.dependencies.dispatch(FetchGamePlayabilityAndProductInfo.Fetch(networking, universeId))
end