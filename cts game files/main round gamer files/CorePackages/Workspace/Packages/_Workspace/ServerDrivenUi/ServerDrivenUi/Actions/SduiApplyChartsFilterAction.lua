-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiApplyChartsFilterAction
-- Decompile time: 2.75 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiLoadTimer = (require(Parent.SduiSharedUtilities)).SduiLoadTimer
local getSduiClientPageScope = SduiCoreSystem.getSduiClientPageScope
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: SduiErrorType (val), SduiActionType (val), Parent (val), getSduiClientPageScope (val)
    -- upvalues: SduiLoadTimer (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.ApplyChartsFilter},
            a3.appPage
        )
        return
    end

    if a3.configKey == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing sduiContext.configKey; filter selections cannot be persisted in client page scope",
                name = SduiActionType.ApplyChartsFilter,
            },
            a3.appPage
        )
        return
    end

    local filterSelections = actionParams.filterSelections
    local Charts = require(Parent.Charts)

    getSduiClientPageScope(a3.configKey).set(Charts.ChartsPageScopeFields.FilterSelections, filterSelections)

    local ChartsPage = SduiLoadTimer.createLoadTimer("ChartsPage")
    ChartsPage.start("filter_refetch")

    local v1 = Charts.fetchChartsPage(ChartsPage, true)

    if v1 then
        v1:finally(function() -- Line: 46; upvalues: ChartsPage (val)
            ChartsPage.logRefreshComplete()
        end)
    end

    return v1
end