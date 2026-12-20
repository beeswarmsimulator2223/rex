-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Utils.createRecentSearchTermsStorage
-- Decompile time: 5.61 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local SafeAppStorageService = require(Parent.AXCommon).Lib.SafeAppStorageService
local getLocalUserId = require(script.Parent.getLocalUserId)
local getAutocompleteQueryKey = require(script.Parent.getAutocompleteQueryKey)
local MarketplaceQueryNormalizer = require(script.Parent.MarketplaceQueryNormalizer)
local GetFIntAXMaxRecentSearchTerms = require(AvatarExperienceSearch.Flags.GetFIntAXMaxRecentSearchTerms)

local function getUserId() -- Line: 38; upvalues: getLocalUserId (val), Players (val)
    return getLocalUserId(Players) or "defaultUserId"
end

return function(a1, a2)
    -- Line: 42
    -- upvalues: getLocalUserId (val), Players (val), SafeAppStorageService (val), HttpService (val)
    -- upvalues: getAutocompleteQueryKey (val), MarketplaceQueryNormalizer (val), GetFIntAXMaxRecentSearchTerms (val)
    -- types: a1: string, a2: table?
    local u4 = if not a2 then false else a2.useMemoryStorage == true

    local function getTerms()
        -- Line: 48
        -- upvalues: getLocalUserId (upval), Players (upval), SafeAppStorageService (upval), a1 (val), u4 (val)
        -- upvalues: HttpService (upval)
        local u3 = getLocalUserId(Players) or "defaultUserId"
        local u9 = SafeAppStorageService.getItem(a1, u4)

        if not u9 or u9 == "" then
            u9 = "{}"
        end

        local u10 = {}
        local success, err = pcall(function()
            -- Line: 59
            -- upvalues: HttpService (upval), u9 (ref), u3 (val), u10 (ref)
            local v1 = HttpService:JSONDecode(u9)

            if v1.userId == u3 then
                u10 = v1.terms or {}
            end
        end)

        if success == false then
            warn((("createRecentSearchTermsStorage(%*) getTerms JSONDecode error: %*"):format(a1, err)))
        end

        return u10
    end

    local function getTermsWithout(a1)
        -- Line: 73
        -- upvalues: getTerms (val), getAutocompleteQueryKey (upval)
        -- types: a1: string
        local v1 = getTerms()
        local v2 = getAutocompleteQueryKey(a1)

        if v2 == nil then
            return v1
        end

        for i, j in v1 do
            if getAutocompleteQueryKey(j) == v2 then
                table.remove(v1, i)
                return v1
            end
        end

        return v1
    end

    local function saveTerms(a1_2)
        -- Line: 89
        -- upvalues: getLocalUserId (upval), Players (upval), HttpService (upval), SafeAppStorageService (upval)
        -- upvalues: a1 (val), u4 (val)
        -- types: a1_2: table
        local u4_2 = (getLocalUserId(Players)) or "defaultUserId"
        local success, err = pcall(function()
            -- Line: 91
            -- upvalues: HttpService (upval), u4_2 (val), a1_2 (val), SafeAppStorageService (upval), a1 (upval)
            -- upvalues: u4 (upval)
            local v1 = HttpService:JSONEncode({userId = u4_2, terms = a1_2})
            SafeAppStorageService.setItem(a1, v1, u4)
            SafeAppStorageService.flush()
        end)

        if success == false then
            local v1 = a1
            warn((("createRecentSearchTermsStorage(%*) saveTerms JSONEncode error: %*"):format(v1, err)))
        end
    end

    return {
        getTerms = getTerms,
        addTerm = function(a1_2)
            -- Line: 102
            -- upvalues: getTerms (val), MarketplaceQueryNormalizer (upval), getAutocompleteQueryKey (upval)
            -- upvalues: getTermsWithout (val), GetFIntAXMaxRecentSearchTerms (upval), getLocalUserId (upval)
            -- upvalues: Players (upval), HttpService (upval), SafeAppStorageService (upval), a1 (val), u4 (val)
            -- types: a1_2: string
            if a1_2 ~= nil and a1_2 ~= "" then
                local v1 = MarketplaceQueryNormalizer.normalizeQueryWhitespace(a1_2)

                if v1 ~= nil and getAutocompleteQueryKey(v1) ~= nil then
                    local u10 = getTermsWithout(v1)
                    table.insert(u10, 1, v1)

                    local v2 = #u10

                    if GetFIntAXMaxRecentSearchTerms() < v2 then
                        table.remove(u10)
                    end

                    local u25 = (getLocalUserId(Players)) or "defaultUserId"
                    local success, err = pcall(function()
                        -- Line: 91
                        -- upvalues: HttpService (upval), u25 (val), u10 (val), SafeAppStorageService (upval)
                        -- upvalues: a1 (upval), u4 (upval)
                        local v1 = HttpService:JSONEncode({userId = u25, terms = u10})
                        SafeAppStorageService.setItem(a1, v1, u4)
                        SafeAppStorageService.flush()
                    end)

                    if success == false then
                        local v3 = a1
                        warn((("createRecentSearchTermsStorage(%*) saveTerms JSONEncode error: %*"):format(v3, err)))
                    end

                    return u10
                end

                return (getTerms())
            end

            return (getTerms())
        end,
        removeTerm = function(a1_2)
            -- Line: 119
            -- upvalues: getTerms (val), getTermsWithout (val), getLocalUserId (upval), Players (upval)
            -- upvalues: HttpService (upval), SafeAppStorageService (upval), a1 (val), u4 (val)
            -- types: a1_2: string
            if a1_2 ~= nil and a1_2 ~= "" then
                local u3 = getTermsWithout(a1_2)
                local u7 = (getLocalUserId(Players)) or "defaultUserId"
                local success, err = pcall(function()
                    -- Line: 91
                    -- upvalues: HttpService (upval), u7 (val), u3 (val), SafeAppStorageService (upval), a1 (upval)
                    -- upvalues: u4 (upval)
                    local v1 = HttpService:JSONEncode({userId = u7, terms = u3})
                    SafeAppStorageService.setItem(a1, v1, u4)
                    SafeAppStorageService.flush()
                end)

                if success == false then
                    local v1 = a1
                    warn((("createRecentSearchTermsStorage(%*) saveTerms JSONEncode error: %*"):format(v1, err)))
                end

                return u3
            end

            return (getTerms())
        end,
        findTermsForQuery = function(a1) -- Line: 130; upvalues: getTerms (val), getAutocompleteQueryKey (upval); types: a1: string
            local v1 = getTerms()

            if a1 ~= nil and a1 ~= "" then
                local v2
                local v3 = getAutocompleteQueryKey(a1)

                if v3 == nil then
                    return v1
                end

                local v4 = {}

                for i, j in v1 do
                    v2 = getAutocompleteQueryKey(j)

                    if v2 and string.sub(v2, 1, #v3) == v3 then
                        table.insert(v4, j)
                    end
                end

                return v4
            end

            return v1
        end,
        clearTerms = function() -- Line: 149; upvalues: SafeAppStorageService (upval), a1 (val), u4 (val)
            SafeAppStorageService.setItem(a1, "{}", u4)
            SafeAppStorageService.flush()
        end,
    }
end