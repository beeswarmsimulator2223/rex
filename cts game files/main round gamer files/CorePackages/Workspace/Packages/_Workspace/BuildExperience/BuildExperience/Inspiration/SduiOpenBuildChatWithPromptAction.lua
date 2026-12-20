-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.SduiOpenBuildChatWithPromptAction
-- Decompile time: 2.03 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getStringParam = SduiCoreSystem.SduiActionParams.getStringParam
local BuildInspirationPageScopeFields = require(script.Parent.BuildInspirationPageScopeFields)
local getBuildInspirationPageScopeHandler = require(script.Parent.getBuildInspirationPageScopeHandler)

return function(a1, a2, a3, a4)
    -- Line: 17
    -- upvalues: getStringParam (val), SduiErrorType (val), SduiActionType (val)
    -- upvalues: getBuildInspirationPageScopeHandler (val), BuildInspirationPageScopeFields (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams
    local v1 = if not actionParams then nil else getStringParam(actionParams, "prompt")

    if v1 ~= nil and not string.match(v1, "^%s*$") then
        local v2 = getBuildInspirationPageScopeHandler(a3, BuildInspirationPageScopeFields.OpenChatWithPrompt, SduiActionType.OpenBuildChatWithPrompt)

        if v2 then
            v2(v1)
        end

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing or blank prompt",
            propName = "prompt",
            name = SduiActionType.OpenBuildChatWithPrompt,
        },
        a3.appPage
    )
end