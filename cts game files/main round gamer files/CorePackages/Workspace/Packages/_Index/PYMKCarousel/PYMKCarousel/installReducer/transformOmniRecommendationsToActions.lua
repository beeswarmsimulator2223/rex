-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.installReducer.transformOmniRecommendationsToActions
-- Decompile time: 2.30 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local Parent = PYMKCarousel.Parent
local llama = require(PYMKCarousel.dependencies).llama
local SocialCommon = require(Parent.SocialCommon)

require(PYMKCarousel.Common.OmniTypes)

local getRecommendationsMetadata = require(script.Parent.getRecommendationsMetadata)
local ContextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes

local function u24(a1, a2) -- Line: 23; upvalues: llama (val); types: a2: string
    local sorts = a1.sorts or {}
    local v1 = llama.List.findWhere(
        sorts,
        function(a1) -- Line: 28; upvalues: a2 (val)
            return a1.treatmentType == a2
        end
    )

    if v1 then
        return sorts[v1]
    end

    return nil
end

return function(a1, a2, a3, a4)
    -- Line: 34
    -- upvalues: getRecommendationsMetadata (val), u24 (val), llama (val), ContextualInfoTypes (val)
    -- types: a3: function?, a4: function?
    local recommendations, v1
    local v2 = {}
    local contentType = a2.contentType
    local treatmentType = a2.treatmentType

    for k, v in pairs(a1) do
        local u24_2 = getRecommendationsMetadata(v, contentType)
        v1 = u24(v, treatmentType)
        recommendations = v1 and v1.recommendations or {}

        if #recommendations ~= 0 then
            if v3 then
                v2 = llama.List.push(v2, v3(v1, u24_2))
            end

            v2 = llama.List.reduce(
                recommendations,
                function(a1, a2, a3_2)
                    -- Line: 56
                    -- upvalues: ContextualInfoTypes (upval), u24_2 (val), a3 (val), llama (upval)
                    local contentStringId = if a2.contentMetadata.contextType
                        ~= ContextualInfoTypes.Contacts then
                        tostring(a2.contentId)
                    else
                        a2.contentStringId
                    local v1 = u24_2[contentStringId]
                    local contentMetadata = a2.contentMetadata

                    if not v1 then
                        return a1
                    end

                    if a3 then
                        return llama.List.push(a1, a3(v1, a3_2, contentMetadata))
                    end

                    return a1
                end,
                v2
            )
        end
    end

    return v2
end