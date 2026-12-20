-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.Flags.UI.FFlagAddPeoplePageCardLayout
-- Decompile time: 1.20 ms

game:DefineFastFlag("AddPeoplePageCardLayout4", false)

local EngineFeature = game:GetEngineFeature("AddPeoplePageLayoutSettings")

return function() -- Line: 5; upvalues: EngineFeature (val)
    return game:GetFastFlag("AddPeoplePageCardLayout4") and EngineFeature
end