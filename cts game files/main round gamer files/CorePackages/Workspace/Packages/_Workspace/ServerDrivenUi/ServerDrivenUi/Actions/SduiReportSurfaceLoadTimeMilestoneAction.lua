-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiReportSurfaceLoadTimeMilestoneAction
-- Decompile time: 6.51 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local SduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker
local Milestone = (require(Parent.TimeToInteractiveTracker)).TimeToInteractiveTracker.Milestone

return function(a1, a2, a3, a4)
    -- Line: 23
    -- upvalues: SduiErrorType (val), SduiActionType (val), getSduiClientPageScope (val)
    -- upvalues: SduiSurfaceLoadTimeTracker (val), Milestone (val)
    -- types: a4: userdata?
    local dependencies = a3.dependencies and a3.dependencies.logger
    local configKey = a3.configKey
    local actionParams = a1 and a1.actionParams

    if actionParams and configKey then
        local v1 = getSduiClientPageScope(configKey).get(SduiSurfaceLoadTimeTracker.SURFACE_LOAD_TIME_PAGE_SCOPE_KEY)

        if not v1 then
            if dependencies then
                dependencies.reportError(
                    SduiErrorType.InvalidActionParams,
                    {
                        name = SduiActionType.ReportSurfaceLoadTimeMilestone,
                        message = ("No surface load timer in page scope for configKey=%*"):format(configKey),
                    },
                    a3.appPage
                )
            end

            return
        end

        local milestone = actionParams.milestone

        if typeof(milestone) ~= "string" then
            if dependencies then
                dependencies.reportError(
                    SduiErrorType.InvalidActionParams,
                    {
                        name = SduiActionType.ReportSurfaceLoadTimeMilestone,
                        message = ("Missing or invalid milestone param, got %*"):format((typeof(milestone))),
                    },
                    a3.appPage
                )
            end

            return
        end

        local metadata_2 = if typeof(actionParams.metadata) ~= "table" then
            nil
        else
            actionParams.metadata

        if milestone == Milestone.SurfaceReady then
            v1.trackSurfaceReady(metadata_2)
            return
        end

        v1.trackOnce(milestone)

        return
    end

    if dependencies then
        dependencies.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParams",
                name = SduiActionType.ReportSurfaceLoadTimeMilestone,
            },
            a3.appPage
        )
    end
end