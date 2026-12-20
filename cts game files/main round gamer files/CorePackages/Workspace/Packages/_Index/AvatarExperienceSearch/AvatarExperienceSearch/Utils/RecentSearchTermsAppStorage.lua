-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Utils.RecentSearchTermsAppStorage
-- Decompile time: 5.04 ms

local EngineFeature = game:GetEngineFeature("AXMarketplaceRecentSearchesStorageKey")
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local getLocalUserId = require(script.Parent.getLocalUserId)
local getAutocompleteQueryKey = require(script.Parent.getAutocompleteQueryKey)
local GetFIntAXMaxRecentSearchTerms = require(AvatarExperienceSearch.Flags.GetFIntAXMaxRecentSearchTerms)
local u43 = AppStorageService

local function getMockAppStorageService() -- Line: 23
    return {
        storage = {},
        GetItem = function(self, a2) -- Line: 26
            return self.storage[a2]
        end,
        SetItem = function(self, a2, a3) -- Line: 29
            self.storage[a2] = a3
        end,
        Flush = function(a1) -- Line: 32
        end,
    }
end

if not EngineFeature then
    u43 = getMockAppStorageService()
end

local function getUserId() -- Line: 42; upvalues: getLocalUserId (val), Players (val)
    return getLocalUserId(Players) or "defaultUserId"
end

local function getTerms() -- Line: 49; upvalues: getLocalUserId (val), Players (val), u43 (ref), HttpService (val)
    local u3 = getLocalUserId(Players) or "defaultUserId"
    local u9 = u43:GetItem("AXMarketplaceRecentSearches") or "{}"
    local u10 = {}

    pcall(function() -- Line: 61; upvalues: HttpService (upval), u9 (val), u3 (val), u10 (ref)
        local v1 = HttpService:JSONDecode(u9)

        if v1.userId == u3 then
            u10 = v1.terms or {}
        end
    end)

    return u10
end

local function removeTerm(a1) -- Line: 70; upvalues: getTerms (val); types: a1: string
    local v1 = getTerms()

    for i, j in v1 do
        if (string.lower(j)) == string.lower(a1) then
            table.remove(v1, i)
            return v1
        end
    end

    return v1
end

local function saveTerms(a1)
    -- Line: 81
    -- upvalues: getLocalUserId (val), Players (val), HttpService (val), u43 (ref)
    -- types: a1: table
    local u4 = (getLocalUserId(Players)) or "defaultUserId"
    pcall(function() -- Line: 84; upvalues: HttpService (upval), u4 (val), a1 (val), u43 (upval)
        local v1 = HttpService:JSONEncode({userId = u4, terms = a1})
        u43:SetItem("AXMarketplaceRecentSearches", v1)
        u43:Flush()
    end)
end

return {
    __mockAppStorageService = function(a1) -- Line: 97; upvalues: u43 (ref), getMockAppStorageService (val)
        u43 = if not a1 then getMockAppStorageService() else a1
    end,
    clearTerms = function() -- Line: 101; upvalues: u43 (ref)
        u43:SetItem("AXMarketplaceRecentSearches", "{}")
        u43:Flush()
    end,
    getTerms = function() -- Line: 106; upvalues: getTerms (val)
        return (getTerms())
    end,
    removeTerm = function(a1)
        -- Line: 110
        -- upvalues: getTerms (val), removeTerm (val), getLocalUserId (val), Players (val), HttpService (val), u43 (ref)
        -- types: a1: string
        if a1 ~= nil and a1 ~= "" then
            local u3 = removeTerm(a1)
            local u7 = (getLocalUserId(Players)) or "defaultUserId"

            pcall(function() -- Line: 84; upvalues: HttpService (upval), u7 (val), u3 (val), u43 (upval)
                local v1 = HttpService:JSONEncode({userId = u7, terms = u3})
                u43:SetItem("AXMarketplaceRecentSearches", v1)
                u43:Flush()
            end)

            return u3
        end

        return (getTerms())
    end,
    addTerm = function(a1)
        -- Line: 120
        -- upvalues: getTerms (val), removeTerm (val), GetFIntAXMaxRecentSearchTerms (val), getLocalUserId (val)
        -- upvalues: Players (val), HttpService (val), u43 (ref)
        -- types: a1: string
        if a1 ~= nil and a1 ~= "" then
            local u3 = removeTerm(a1)
            table.insert(u3, 1, a1)

            local v1 = #u3

            if GetFIntAXMaxRecentSearchTerms() < v1 then
                table.remove(u3)
            end

            local u18 = (getLocalUserId(Players)) or "defaultUserId"
            pcall(function() -- Line: 84; upvalues: HttpService (upval), u18 (val), u3 (val), u43 (upval)
                local v1 = HttpService:JSONEncode({userId = u18, terms = u3})
                u43:SetItem("AXMarketplaceRecentSearches", v1)
                u43:Flush()
            end)

            return u3
        end

        return (getTerms())
    end,
    findTermsForQuery = function(a1) -- Line: 139; upvalues: getTerms (val); types: a1: string
        local v1 = getTerms()

        if a1 ~= nil and a1 ~= "" then
            local lower, v2
            local v3 = {}

            for i, j in v1 do
                lower = string.lower
                v2 = string.len(a1)

                if (lower((string.sub(j, 1, v2)))) == string.lower(a1) then
                    table.insert(v3, j)
                end
            end

            return v3
        end

        return v1
    end,
    findTermsForAutocompleteKey = function(a1) -- Line: 158; upvalues: getTerms (val), getAutocompleteQueryKey (val); types: a1: string
        local v1 = getTerms()

        if a1 ~= nil and a1 ~= "" then
            local v2
            local v3 = {}

            for i, j in v1 do
                v2 = getAutocompleteQueryKey(j)

                if v2 and string.sub(v2, 1, #a1) == a1 then
                    table.insert(v3, j)
                end
            end

            return v3
        end

        return v1
    end,
}