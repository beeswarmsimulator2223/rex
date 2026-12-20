-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGenre
-- Decompile time: 0.41 ms

local ExperienceGenreStoreTypes = require(script.ExperienceGenreStoreTypes)
return {
    createExperienceGenreStore = require(script.createExperienceGenreStore),
    getExperienceGenreStore = require(script.getExperienceGenreStore),
    syncExperienceGenreToGameInfo = require(script.syncExperienceGenreToGameInfo).syncExperienceGenreToGameInfo,
    ExperienceGenreStoreTypes = ExperienceGenreStoreTypes,
}