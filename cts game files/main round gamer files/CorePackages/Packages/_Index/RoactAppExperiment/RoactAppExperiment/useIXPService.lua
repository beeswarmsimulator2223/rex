-- Script path: game:GetService("CorePackages").Packages._Index.RoactAppExperiment.RoactAppExperiment.useIXPService
-- Decompile time: 0.55 ms

local RoactAppExperiment = script:FindFirstAncestor("RoactAppExperiment")
local IXPService = game:GetService("IXPService")
local React = require(RoactAppExperiment.Parent.React)
local ExperimentContext = require(script.Parent.ExperimentContext)

return function() -- Line: 8; upvalues: React (val), ExperimentContext (val), IXPService (val)
    local v1 = React.useContext(ExperimentContext)

    if v1 then
        return v1
    end

    return IXPService
end