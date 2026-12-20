-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.SduiDismissPromptAction
-- Decompile time: 6.96 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local reportPromptDismiss = require(SduiSharedContent.Actions.reportPromptDismiss)

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: SduiErrorType (val), getSduiApiStore (val), reportPromptDismiss (val), SduiLoadTimer (val)
    -- upvalues: SduiParseHelpers (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "DismissPrompt", message = "Missing actionParams"},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local promptType = actionParams.promptType

    if typeof(promptType) ~= "string" then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = "DismissPrompt",
                propName = "promptType",
                message = ("Invalid or missing promptType: %*"):format(promptType),
            },
            a3.appPage
        )
        return
    end

    local promptId = actionParams.promptId

    if promptId ~= nil and typeof(promptId) ~= "string" then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = "DismissPrompt",
                propName = "promptId",
                message = ("Invalid promptId: %*"):format(promptId),
            },
            a3.appPage
        )
        return
    end

    local u55 = getSduiApiStore()
    local u59 = u55.dismissEntry(promptType)

    ;((reportPromptDismiss(a3.dependencies.networking, promptType, promptId)):andThen(function()
        -- Line: 73
        -- upvalues: u59 (val), u55 (val), SduiLoadTimer (upval)
        for i, j in u59 do
            u55.refreshFromApi({configKey = j, loadTimer = SduiLoadTimer.createLoadTimer(j)})
        end
    end)):catch(function(a1) -- Line: 81; upvalues: a3 (val), SduiErrorType (upval), SduiParseHelpers (upval)
        a3.dependencies.logger.reportError(
            SduiErrorType.ActionNetworkRequestFailed,
            {
                name = "DismissPrompt",
                message = "reportPromptDismiss failed: " .. SduiParseHelpers.stringifyValue(a1),
            },
            a3.appPage
        )
    end)
end