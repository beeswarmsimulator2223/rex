-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Api.userAvatarConfigurationsCache
-- Decompile time: 3.52 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local Promise = require(Parent.Promise)
local parseUserAvatarConfigurationsV4 = require(AvatarExperienceProfilePictureEditor.Shared.parseUserAvatarConfigurationsV4).parseUserAvatarConfigurationsV4

require(AvatarExperienceProfilePictureEditor.Shared.parseCloseupCameraConfig)

local userAvatarConfigurationsApi = require(script.Parent.userAvatarConfigurationsApi)
local u23 = {}
local u24 = {}

local function normalizeSelectionTypes(a1) -- Line: 25
    if typeof(a1) == "string" then
        return {a1}
    end

    local v1 = table.clone(a1)
    table.sort(v1)

    return v1
end

local function clearCacheEntry(a1) -- Line: 39; upvalues: u23 (val), u24 (val); types: a1: string
    u23[a1] = nil
    u24[a1] = nil
end

return {
    buildCacheKey = function(a1, a2) -- Line: 35; types: a1: string
        local v1
        local concat = table.concat

        if typeof(a2) ~= "string" then
            local v2 = table.clone(a2)
            table.sort(v2)

            v1 = v2
        else
            v1 = {a2}
        end

        return (("%*:%*"):format(a1, (concat(v1, ","))))
    end,
    fetchCached = function(a1, a2, a3)
        -- Line: 53
        -- upvalues: userAvatarConfigurationsApi (val), u23 (val), Promise (val), u24 (val)
        -- upvalues: parseUserAvatarConfigurationsV4 (val)
        -- types: a2: string
        local v1
        local DEFAULT_SELECTION_TYPES = a3 or userAvatarConfigurationsApi.DEFAULT_SELECTION_TYPES
        local concat = table.concat

        if typeof(DEFAULT_SELECTION_TYPES) ~= "string" then
            local v2 = table.clone(DEFAULT_SELECTION_TYPES)
            table.sort(v2)

            v1 = v2
        else
            v1 = {DEFAULT_SELECTION_TYPES}
        end

        local u31 = ("%*:%*"):format(a2, (concat(v1, ",")))
        local v3 = u23[u31]

        if v3 then
            return Promise.resolve(v3)
        end

        local v4 = u24[u31]

        if v4 then
            return v4
        end

        local v5 = ((userAvatarConfigurationsApi.fetchUserAvatarConfigurations(a1, a2, DEFAULT_SELECTION_TYPES)):andThen(function(a1)
            -- Line: 69
            -- upvalues: parseUserAvatarConfigurationsV4 (upval), u23 (upval), u31 (val), u24 (upval)
            local v1 = {response = a1, parsed = parseUserAvatarConfigurationsV4(a1.responseBody)}
            u23[u31] = v1
            u24[u31] = nil

            return v1
        end)):catch(function(a1) -- Line: 78; upvalues: u24 (upval), u31 (val), Promise (upval)
            u24[u31] = nil
            return Promise.reject(a1)
        end)
        u24[u31] = v5

        return v5
    end,
    invalidate = function(a1) -- Line: 44; upvalues: u23 (val), u24 (val); types: a1: string
        local v1
        local v2 = ("%*:"):format(a1)

        for i in u23 do
            v1 = #v2

            if string.sub(i, 1, v1) == v2 then
                u23[i] = nil
                u24[i] = nil
            end
        end
    end,
    clearCacheForTests = function() -- Line: 87; upvalues: u23 (val), u24 (val)
        table.clear(u23)
        table.clear(u24)
    end,
}