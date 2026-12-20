-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.getBuildInspirationPageScopeHandler
-- Decompile time: 1.42 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

return function(a1, a2, a3)
    -- Line: 10
    -- upvalues: SduiCoreSystem (val), SduiErrorType (val)
    -- types: a2: string, a3: string
    local configKey = a1.configKey
    local v1 = if not configKey then
        nil
    else
        SduiCoreSystem.getSduiClientPageScope(configKey).get(a2)

    if typeof(v1) == "function" then
        return v1
    end

    a1.dependencies.logger.reportError(
        SduiErrorType.FailedToExecuteAction,
        {name = a3, message = ("No %* handler for page %*"):format(a2, configKey)},
        a1.appPage
    )

    return nil
end