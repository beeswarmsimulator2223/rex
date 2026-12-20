-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript.Actions.SetUniverseId
-- Decompile time: 1.24 ms

local Parent = script:FindFirstAncestor("ExperienceLoadingScript").Parent
local Rodux = require(Parent.Rodux)
local ArgCheck = require(Parent.ArgCheck)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 7; upvalues: ArgCheck (val)
        ArgCheck.isType(a1, "table", "SetUniverseId action expects gameIds to be a table")
        return {universeId = a1.universeId, placeId = a1.placeId}
    end
)