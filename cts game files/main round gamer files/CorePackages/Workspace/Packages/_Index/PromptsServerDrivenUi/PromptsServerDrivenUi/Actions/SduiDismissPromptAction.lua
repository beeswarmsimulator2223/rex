-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PromptsServerDrivenUi.PromptsServerDrivenUi.Actions.SduiDismissPromptAction
-- Decompile time: 2.72 ms

local PromptsServerDrivenUi = script:FindFirstAncestor("PromptsServerDrivenUi")
local Parent = PromptsServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local reportPromptDismiss = require(Parent.SduiSharedContent).reportPromptDismiss
local FFlagSduiDismissPromptPageScope = require(Parent.SharedFlags).FFlagSduiDismissPromptPageScope
local setPromptDismissedInPageScope = require(PromptsServerDrivenUi.Actions.setPromptDismissedInPageScope)

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: SduiErrorType (val), getSduiApiStore (val), FFlagSduiDismissPromptPageScope (val)
    -- upvalues: setPromptDismissedInPageScope (val), reportPromptDismiss (val), SduiLoadTimer (val)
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

    if FFlagSduiDismissPromptPageScope then
        local configKey = a3.configKey

        if typeof(configKey) ~= "string" then
            if #u59 == 0 then
                a3.dependencies.logger.reportError(
                    SduiErrorType.InvalidActionParams,
                    {
                        name = "DismissPrompt",
                        message = "Missing sduiContext.configKey for page-scope dismiss",
                    },
                    a3.appPage
                )
            end
        elseif configKey ~= "" then
            setPromptDismissedInPageScope(configKey, promptType)
        elseif #u59 == 0 then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    name = "DismissPrompt",
                    message = "Missing sduiContext.configKey for page-scope dismiss",
                },
                a3.appPage
            )
        end
    end

    ;((reportPromptDismiss(a3.dependencies.networking, promptType, promptId)):andThen(function()
        -- Line: 88
        -- upvalues: u59 (val), u55 (val), SduiLoadTimer (upval)
        for i, j in u59 do
            u55.refreshFromApi({configKey = j, loadTimer = SduiLoadTimer.createLoadTimer(j)})
        end
    end)):catch(function(a1) -- Line: 96; upvalues: a3 (val), SduiErrorType (upval), SduiParseHelpers (upval)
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