-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGenre.getExperienceGenreStore
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createExperienceGenreStore = require(script.Parent.createExperienceGenreStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createExperienceGenreStore (val)
    return createExperienceGenreStore()
end)