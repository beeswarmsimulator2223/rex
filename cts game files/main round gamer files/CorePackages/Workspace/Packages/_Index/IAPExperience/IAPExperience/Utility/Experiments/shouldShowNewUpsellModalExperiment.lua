-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.Experiments.shouldShowNewUpsellModalExperiment
-- Decompile time: 0.53 ms

local Parent_3 = script.Parent.Parent.Parent
local FFlagNewUpsellModalExperiment = require(Parent_3.Flags.FFlagNewUpsellModalExperiment)
local u13 = game:DefineFastFlag("NewUpsellModalExperimentForPlatform", false)

return function() -- Line: 7; upvalues: FFlagNewUpsellModalExperiment (val), u13 (val)
    return FFlagNewUpsellModalExperiment or u13
end