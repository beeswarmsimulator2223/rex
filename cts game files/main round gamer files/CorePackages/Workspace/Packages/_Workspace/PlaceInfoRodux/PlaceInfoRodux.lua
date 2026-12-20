-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlaceInfoRodux.PlaceInfoRodux
-- Decompile time: 1.72 ms

local v1 = {
    FFlagUsePlaceInfoController = game:DefineFastFlag("UsePlaceInfoController2", false),
    FFlagUseUniverseVotesController = game:DefineFastFlag("UseUniverseVotesController", false),
}
return {
    Actions = require(script.Actions),
    Flags = v1,
    Models = require(script.Models),
    PlaceInfoController = if not v1.FFlagUsePlaceInfoController then nil else require(script.PlaceInfoController),
    UniverseVotesController = if not v1.FFlagUseUniverseVotesController then nil else require(script.UniverseVotesController),
    Reducers = require(script.Reducers),
    Thunks = require(script.Thunks),
}