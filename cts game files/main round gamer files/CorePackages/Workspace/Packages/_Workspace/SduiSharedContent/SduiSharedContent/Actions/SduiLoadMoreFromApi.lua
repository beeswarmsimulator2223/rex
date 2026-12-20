-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.SduiLoadMoreFromApi
-- Decompile time: 3.12 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiPageAnalytics = SduiSharedUtilities.SduiPageAnalytics
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: SduiErrorType (val), SduiActionType (val), SduiPageAnalytics (val), SduiLoadTimer (val)
    -- upvalues: getSduiApiStore (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.LoadMoreFromApi},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local configKey = actionParams.configKey

    if typeof(configKey) ~= "string" then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "configKey",
                name = SduiActionType.LoadMoreFromApi,
                message = ("Invalid or missing configKey: %*"):format(configKey),
            },
            a3.appPage
        )
        return
    end

    local surfaceKey = actionParams.surfaceKey

    if typeof(surfaceKey) ~= "string" then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "surfaceKey",
                name = SduiActionType.LoadMoreFromApi,
                message = ("Invalid or missing surfaceKey: %*"):format(surfaceKey),
            },
            a3.appPage
        )
        return
    end

    SduiPageAnalytics.sendLoadMoreEvent(surfaceKey)

    local u67 = SduiLoadTimer.createLoadTimer(surfaceKey)
    u67.start("loadMore")

    ;((getSduiApiStore()).loadMoreFromApi({configKey = configKey, loadTimer = u67})):finally(function()
        -- Line: 61
        -- upvalues: u67 (val)
        u67.logRefreshComplete()
    end)
end