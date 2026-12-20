-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnableSquadRegroupExperimentation
-- Decompile time: 2.66 ms

local FFlagForceEnableSquadRegroup = require(script.Parent.FFlagForceEnableSquadRegroup)
local v1 = game:DefineFastFlag("EnableSquadRegroupExperimentation1", false)
local FFlagEnableSquadRegroupExperimentationSmallScreenFix = require(script.Parent.FFlagEnableSquadRegroupExperimentationSmallScreenFix)

return FFlagForceEnableSquadRegroup or v1 or FFlagEnableSquadRegroupExperimentationSmallScreenFix