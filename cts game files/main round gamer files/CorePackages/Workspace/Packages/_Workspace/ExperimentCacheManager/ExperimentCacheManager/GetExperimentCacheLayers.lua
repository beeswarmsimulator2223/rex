-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperimentCacheManager.ExperimentCacheManager.GetExperimentCacheLayers
-- Decompile time: 0.63 ms

local Parent = script:FindFirstAncestor("ExperimentCacheManager").Parent
local Dash = require(Parent.Dash)
local getAllAppUserLayers = require(Parent.ExperimentLayers).getAllAppUserLayers

return function() -- Line: 5; upvalues: getAllAppUserLayers (val), Dash (val)
    return Dash.values((getAllAppUserLayers()))
end