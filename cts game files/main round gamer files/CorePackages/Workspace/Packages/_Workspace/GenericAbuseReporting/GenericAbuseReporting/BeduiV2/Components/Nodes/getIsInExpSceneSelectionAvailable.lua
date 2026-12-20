-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.getIsInExpSceneSelectionAvailable
-- Decompile time: 2.27 ms

local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local IXPService = game:GetService("IXPService")
local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local SharedFlags = require(Parent.SharedFlags)
local FStringReportMenuIXPLayer = SharedFlags.FStringReportMenuIXPLayer
local FStringSelectInSceneIXPField = SharedFlags.FStringSelectInSceneIXPField

local function isInSelectInSceneExperiment()
    -- Line: 13
    -- upvalues: IXPService (val), FStringReportMenuIXPLayer (val), FStringSelectInSceneIXPField (val)
    local success, err = pcall(function() -- Line: 14; upvalues: IXPService (upval), FStringReportMenuIXPLayer (upval)
        return IXPService:GetUserLayerVariables(FStringReportMenuIXPLayer)
    end)

    if success and err and err[FStringSelectInSceneIXPField] ~= nil then
        IXPService:LogUserLayerExposure(FStringReportMenuIXPLayer)
        return err[FStringSelectInSceneIXPField]
    end

    return false
end

return function()
    -- Line: 33
    -- upvalues: ExperienceStateCaptureService (val), IXPService (val), FStringReportMenuIXPLayer (val)
    -- upvalues: FStringSelectInSceneIXPField (val)
    if not game:GetEngineFeature("SafetyServiceCaptureModeReportProp")
        or not game:GetEngineFeature("CaptureModeEnabled")
        or not game:GetEngineFeature("ExperienceStateCaptureHiddenSelection") then
        return false
    end

    if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled")
        and not ExperienceStateCaptureService:CanEnterCaptureMode() then
        return false
    end

    local success, err = pcall(function() -- Line: 14; upvalues: IXPService (upval), FStringReportMenuIXPLayer (upval)
        return IXPService:GetUserLayerVariables(FStringReportMenuIXPLayer)
    end)

    if success and err and err[FStringSelectInSceneIXPField] ~= nil then
        IXPService:LogUserLayerExposure(FStringReportMenuIXPLayer)
        return err[FStringSelectInSceneIXPField]
    end

    return false
end