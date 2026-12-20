-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PromptsServerDrivenUi.PromptsServerDrivenUi.Actions.SduiSetMilestoneCountAction
-- Decompile time: 1.95 ms

local PromptsServerDrivenUi = script:FindFirstAncestor("PromptsServerDrivenUi")
local Parent = PromptsServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local setMilestoneCount = require(PromptsServerDrivenUi.Actions.setMilestoneCount)

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: SduiErrorType (val), setMilestoneCount (val), SduiParseHelpers (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "SetMilestoneCount", message = "Missing actionParams"},
            a3.appPage
        )
        return
    end

    local milestoneId = actionParams.milestoneId

    if typeof(milestoneId) == "string" and milestoneId ~= "" then
        local count = actionParams.count

        if typeof(count) == "number"
            and not (count < 0)
            and not (count > 2147483647)
            and count == math.floor(count) then
            (setMilestoneCount(a3.dependencies.networking, milestoneId, count)):catch(function(a1)
                -- Line: 50
                -- upvalues: a3 (val), SduiErrorType (upval), SduiParseHelpers (upval)
                a3.dependencies.logger.reportError(
                    SduiErrorType.ActionNetworkRequestFailed,
                    {
                        name = "SetMilestoneCount",
                        message = "setMilestoneCount failed: " .. SduiParseHelpers.stringifyValue(a1),
                    },
                    a3.appPage
                )
            end)
            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = "SetMilestoneCount",
                propName = "count",
                message = ("Invalid or missing count: %*"):format(count),
            },
            a3.appPage
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            name = "SetMilestoneCount",
            propName = "milestoneId",
            message = ("Invalid or missing milestoneId: %*"):format(milestoneId),
        },
        a3.appPage
    )
end