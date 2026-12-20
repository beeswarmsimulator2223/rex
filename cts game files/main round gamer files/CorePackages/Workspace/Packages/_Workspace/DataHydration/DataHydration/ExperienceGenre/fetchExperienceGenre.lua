-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGenre.fetchExperienceGenre
-- Decompile time: 4.47 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBuilder = require(Parent.UrlBuilder)
local UrlBase = UrlBuilder.UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)
local ExperienceGenreStoreTypes = require(script.Parent.ExperienceGenreStoreTypes)
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function resolveMutatingNetwork(a1)
    -- Line: 21
    -- upvalues: withCsrfRetry (val), HttpClient (val)
    -- types: a1: table?
    return (a1 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork())
end

return {
    fetchExperienceGenre = function(a1, a2, a3)
        -- Line: 29
        -- upvalues: UrlBase (val), ExperienceGenreStoreTypes (val), fetch (val), UrlBuilder (val), asPromise (val)
        -- types: a1: number, a3: table?
        local v1 = a3 or {}
        local baseUrl = v1.baseUrl or UrlBase.APIS
        local v2 = a2 or {}
        local v3 = {universeId = a1}
        local genreTaxonomyVersion = v2.genreTaxonomyVersion
            or ExperienceGenreStoreTypes.DEFAULT_TAXONOMY_VERSION
        v3.genreTaxonomyVersion = genreTaxonomyVersion

        if v2.includeGenreTaxonomyVersion then
            v3["responseOptions.includeGenreTaxonomyVersion"] = "true"
        end

        if v2.includeUpdateLockExpirationTime then
            v3["responseOptions.includeUpdateLockExpirationTime"] = "true"
        end

        if v2.includeVerificationState then
            v3["responseOptions.includeVerificationState"] = "true"
        end

        if v2.includeAppealState then
            v3["responseOptions.includeAppealState"] = "true"
        end

        if v2.includeCreatorSelectedGenre then
            v3["responseOptions.includeCreatorSelectedGenre"] = "true"
        end

        if v2.includeNotifyGenreChange then
            v3["responseOptions.includeNotifyGenreChange"] = "true"
        end

        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "experience-genre.get",
                network = v1.network,
                url = UrlBuilder.UrlBuilder.addQueryString(baseUrl .. "/experience-genre-api/v1/Creator/ExperienceGenre", v3),
                decode = function(a1) -- Line: 66
                    return a1
                end,
            }))
        )
    end,
    setExperienceGenre = function(a1, a2)
        -- Line: 73
        -- upvalues: UrlBase (val), ExperienceGenreStoreTypes (val), fetch (val), withCsrfRetry (val), HttpClient (val)
        -- upvalues: asPromise (val)
        -- types: a2: table?
        local baseUrl = (a2 or {}).baseUrl or UrlBase.APIS
        local v1 = {universeId = a1.universeId, genre = a1.genre}
        local genreTaxonomyVersion = a1.genreTaxonomyVersion
            or ExperienceGenreStoreTypes.DEFAULT_TAXONOMY_VERSION
        v1.genreTaxonomyVersion = genreTaxonomyVersion

        if a1.responseOptions then
            v1.responseOptions = a1.responseOptions
        end

        local v2 = {method = "POST", analyticsKey = "experience-genre.set"}
        local network = (a2 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network
        v2.url = baseUrl .. "/experience-genre-api/v1/Creator/ExperienceGenre"
        v2.body = v1

        function v2.decode(a1) -- Line: 95
            return a1
        end

        return asPromise((fetch(v2)))
    end,
}