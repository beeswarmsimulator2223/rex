-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PromptsServerDrivenUi.PromptsServerDrivenUi.Actions.SduiIncrementMilestoneCountAction
-- Decompile time: 1.55 ms

local PromptsServerDrivenUi = script:FindFirstAncestor("PromptsServerDrivenUi")
local Parent = PromptsServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local incrementMilestoneCount = require(PromptsServerDrivenUi.Actions.incrementMilestoneCount)

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: SduiErrorType (val), incrementMilestoneCount (val), SduiParseHelpers (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "IncrementMilestoneCount", message = "Missing actionParams"},
            a3.appPage
        )
        return
    end

    local milestoneId = actionParams.milestoneId

    if typeof(milestoneId) == "string" and milestoneId ~= "" then
        (incrementMilestoneCount(a3.dependencies.networking, milestoneId)):catch(function(a1)
            -- Line: 39
            -- upvalues: a3 (val), SduiErrorType (upval), SduiParseHelpers (upval)
            a3.dependencies.logger.reportError(
                SduiErrorType.ActionNetworkRequestFailed,
                {
                    name = "IncrementMilestoneCount",
                    message = "incrementMilestoneCount failed: " .. SduiParseHelpers.stringifyValue(a1),
                },
                a3.appPage
            )
        end)
        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            name = "IncrementMilestoneCount",
            propName = "milestoneId",
            message = ("Invalid or missing milestoneId: %*"):format(milestoneId),
        },
        a3.appPage
    )
end