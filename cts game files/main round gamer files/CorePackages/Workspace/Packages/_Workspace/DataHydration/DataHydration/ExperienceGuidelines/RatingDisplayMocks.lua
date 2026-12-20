-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGuidelines.RatingDisplayMocks
-- Decompile time: 4.33 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpService = game:GetService("HttpService")
local HttpClient = require(Parent.HttpClient)

require(script.Parent.ExperienceGuidelinesStoreTypes)

local function bodyOf(a1) -- Line: 58
    local body = a1.body
    assert(typeof(body) == "string", "rating display mock expects a JSON string body")

    return body
end

return {
    PEGI_7 = {
        sourceType = "RATING_SOURCE_TYPE_RA",
        source = "PEGI",
        rating = "PEGI 7",
        tier = "RATING_TIER_NON_MATURE",
        fullIconVariant = {
            contentId = "rbxassetid://0",
            widthPx = 64,
            heightPx = 78,
            aspectRatio = 0.82,
            contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY",
        },
        minimizedIconVariant = {
            contentId = "rbxassetid://0",
            widthPx = 24,
            heightPx = 29,
            aspectRatio = 0.82,
            contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY",
        },
        localizedDescriptorStrings = {"Mild Violence"},
        iarc = {
            raid = 2,
            ageId = 7,
            productId = "0-00000000",
            interactiveElementsStrings = {"In-Game Purchases"},
        },
    },
    CONTENT_MATURITY_MODERATE = {
        sourceType = "RATING_SOURCE_TYPE_CONTENT_MATURITY",
        source = "Roblox",
        rating = "Moderate",
        tier = "RATING_TIER_MATURE",
        fullIconVariant = {
            contentId = "rbxassetid://0",
            widthPx = 64,
            heightPx = 64,
            aspectRatio = 1,
            contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY",
        },
        minimizedIconVariant = {
            contentId = "rbxassetid://0",
            widthPx = 24,
            heightPx = 24,
            aspectRatio = 1,
            contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY",
        },
        localizedDescriptorStrings = {"Moderate Violence"},
        contentMaturity = {creatorOverrides = ""},
    },
    createRatingDisplayMockNetwork = function(a1) -- Line: 65; upvalues: HttpService (val), HttpClient (val); types: a1: table
        local function ratingFor(a1_2) -- Line: 68; upvalues: a1 (val); types: a1_2: number
            local v1 = a1[a1_2]

            if v1 == nil then
                return nil
            end

            local v2 = table.clone(v1)
            v2.universeId = a1_2

            return v2
        end

        return HttpClient.createMockNetwork({
            routes = {
                {
                    pattern = "/v2beta1/batch-rating-display",
                    respond = function(a1_2) -- Line: 81; upvalues: HttpService (upval), a1 (val)
                        local v1, v2, v3
                        local v4 = {}
                        local v5 = HttpService
                        local body = a1_2.body

                        assert(typeof(body) == "string", "rating display mock expects a JSON string body")

                        local universeIds = v5:JSONDecode(body).universeIds
                        local v6 = nil
                        local v7 = nil

                        for i, j in universeIds, v6, v7 do
                            v2 = a1[j]

                            if v2 ~= nil then
                                v3 = table.clone(v2)
                                v3.universeId = j
                                v1 = v3
                            else
                                v1 = nil
                            end

                            if v1 then
                                table.insert(v4, v1)
                            end
                        end

                        return {displayRating = v4}
                    end,
                },
            },
        })
    end,
}