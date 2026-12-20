-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Experiments.enrolledInLuafiedRecoveryExperiment
-- Decompile time: 0.85 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local AppBtidLayers = (require(Parent.ExperimentLayers)).AppBtidLayers

return function() -- Line: 7; upvalues: IXPServiceWrapper (val), AppBtidLayers (val)
    local BTIDLayerData = IXPServiceWrapper:GetBTIDLayerData(AppBtidLayers.AccountRecoveryUILayer)
    IXPServiceWrapper:LogBrowserTrackerLayerExposure(AppBtidLayers.AccountRecoveryUILayer)

    if not BTIDLayerData then
        return false
    end

    return BTIDLayerData.shouldShowLuafiedRecoveryFlow or false
end