-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGenre.createExperienceGenreStore
-- Decompile time: 3.20 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local fetchExperienceGenre = require(script.Parent.fetchExperienceGenre)
local syncExperienceGenreToGameInfo = require(script.Parent.syncExperienceGenreToGameInfo).syncExperienceGenreToGameInfo

require(script.Parent.ExperienceGenreStoreTypes)

local u28 = {
    includeGenreTaxonomyVersion = true,
    includeUpdateLockExpirationTime = true,
    includeVerificationState = true,
    includeAppealState = true,
    includeCreatorSelectedGenre = true,
    includeNotifyGenreChange = true,
}

return function(a1)
    -- Line: 31
    -- upvalues: u28 (val), createSingleEntityResolver (val), fetchExperienceGenre (val)
    -- upvalues: syncExperienceGenreToGameInfo (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local defaultGetOptions = v1.defaultGetOptions

    if not defaultGetOptions then
        defaultGetOptions = u28
    end

    local u13 = createSingleEntityResolver(function(a1)
        -- Line: 36
        -- upvalues: fetchExperienceGenre (upval), defaultGetOptions (val), u3 (val)
        -- types: a1: number
        return fetchExperienceGenre.fetchExperienceGenre(a1, defaultGetOptions, u3)
    end)

    return {
        getExperienceGenre = u13.get,
        fetchExperienceGenre = u13.fetch,
        getAndFetchExperienceGenre = u13.getAndFetch,
        setExperienceGenre = function(a1)
            -- Line: 40
            -- upvalues: fetchExperienceGenre (upval), u3 (val), u13 (val), syncExperienceGenreToGameInfo (upval)
            return (fetchExperienceGenre.setExperienceGenre(a1, u3)):andThen(function(a1_2)
                -- Line: 41
                -- upvalues: u13 (upval), a1 (val), syncExperienceGenreToGameInfo (upval)
                u13.update(a1.universeId, a1_2)
                syncExperienceGenreToGameInfo(a1.universeId, nil, a1_2.genre)

                return a1_2
            end)
        end,
        updateExperienceGenre = u13.update,
        clear = u13.clear,
        dispose = u13.dispose,
    }
end