-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Flags.FFlagBuildExperienceMonetizationManageKinds
-- Decompile time: 0.57 ms

local FFlagBuildExperienceMonetizationMultiKind = require(script.Parent.FFlagBuildExperienceMonetizationMultiKind)
local FFlagBuildExperienceMonetizationNativeUI = require(script.Parent.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceMonetizationProductEditing = require(script.Parent.FFlagBuildExperienceMonetizationProductEditing)

return game:DefineFastFlag("BuildExperienceMonetizationManageKinds", false)
    and FFlagBuildExperienceMonetizationMultiKind
        and FFlagBuildExperienceMonetizationNativeUI and FFlagBuildExperienceMonetizationProductEditing