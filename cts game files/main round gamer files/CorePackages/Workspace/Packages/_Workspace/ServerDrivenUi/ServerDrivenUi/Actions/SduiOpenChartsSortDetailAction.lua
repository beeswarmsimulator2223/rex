-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenChartsSortDetailAction
-- Decompile time: 4.66 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local navigateToChartsSortDetailPage = (require(Parent.Charts)).navigateToChartsSortDetailPage
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType

return function(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: SduiErrorType (val), SduiActionType (val), navigateToChartsSortDetailPage (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenChartsSortDetail},
            a3.appPage
        )
        return
    end

    local sortId = actionParams.sortId or actionParams.sort_id

    if sortId ~= nil and sortId ~= "" then
        navigateToChartsSortDetailPage(
            a3.dependencies.getNavigation(),
            {sortId = sortId, pageContext = a3.appPage}
        )
        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {message = "Missing sortId", name = SduiActionType.OpenChartsSortDetail},
        a3.appPage
    )
end