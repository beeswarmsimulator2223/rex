-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Experiment.XboxPrimaryNavIXPTest
-- Decompile time: 1.89 ms

local CorePackages = game:GetService("CorePackages")
local AppUserLayers = require(CorePackages.Workspace.Packages.ExperimentLayers).AppUserLayers
local makeExperiment = require(script.Parent.makeExperiment)
local u21 = game:DefineFastFlag("XboxPrimaryNavABIXPEnabled", false)
local u27 = game:DefineFastFlag("XboxPrimaryNavABIXPEnrolledForAll", false)
local u33 = game:DefineFastString("XboxPrimaryNavABIXPVariable", "tenFootPrimaryNavEnabled")
local u34 = {}
local v1 = makeExperiment("OnUserLayerLoadingStatusChanged", "GetUserLayerLoadingStatus", "GetUserLayerVariables", "LogUserLayerExposure", "GetUserStatusForLayer")

return {
    isEnabled = function() -- Line: 37; upvalues: u27 (val), u21 (val)
        return u27 or u21
    end,
    isEnrolledForAll = function() -- Line: 33; upvalues: u27 (val)
        return u27
    end,
    isUserEnrolled = function() -- Line: 41; upvalues: u27 (val), u21 (val), u34 (ref), AppUserLayers (val), u33 (val)
        if u27 then
            return true
        end

        if not (u27 or u21) then
            return false
        end

        local v1 = u34[AppUserLayers.XboxClassicUILayer] or {}

        return v1[u33] or false
    end,
    layer = AppUserLayers.XboxClassicUILayer,
    experiment = v1,
    setExperimentState = function(a1) -- Line: 29; upvalues: u34 (ref)
        u34 = a1
    end,
}