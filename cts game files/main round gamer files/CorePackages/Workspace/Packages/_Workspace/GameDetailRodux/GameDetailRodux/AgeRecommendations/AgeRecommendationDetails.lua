-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.AgeRecommendations.AgeRecommendationDetails
-- Decompile time: 5.78 ms

local Parent = script:FindFirstAncestor("GameDetailRodux").Parent
local Dash = require(Parent.Dash)
local t = require(Parent.t)
local Result = require(Parent.Result)
local u15 = {}

function u15.new() -- Line: 47
    return {}
end

u15.validateModel = t.interface({
    summary = t.interface({
        ageRecommendation = t.optional(
            t.interface({
                displayName = t.optional(t.string),
                displayNameWithHeaderShort = t.optional(t.string),
                minimumAge = t.number,
                minimumAgeDisplay = t.optional(t.string),
                contentMaturity = t.optional(t.string),
                igrsRating = t.optional(t.string),
                igrsRatingDisplayMessage = t.optional(t.string),
            })
        ),
    }),
    descriptorUsages = t.optional(
        t.array(
            t.interface({
                name = t.optional(t.string),
                followsComplianceApi = t.optional(t.boolean),
                descriptor = t.interface({
                    name = t.string,
                    displayName = t.string,
                    complianceApiSupported = t.boolean,
                    iconUrl = t.optional(t.string),
                    localeCode = t.optional(t.string),
                }),
                descriptorDimensionUsages = t.optional(
                    t.array(
                        t.interface({
                            dimensionName = t.optional(t.string),
                            dimensionValue = t.optional(t.string),
                        })
                    )
                ),
            })
        )
    ),
})

function u15.mock(a1) -- Line: 80; upvalues: u15 (val), Dash (val)
    local v1 = u15.new()
    v1.summary = {ageRecommendation = {displayName = "13+", minimumAge = 13}}
    v1.descriptorUsages = {
        {
            name = "blood",
            descriptor = {
                complianceApiSupported = false,
                displayName = "Blood",
                iconUrl = "https://images.rbxcdn.com/blood-icon.svg",
                name = "blood",
            },
            descriptorDimensionUsages = {
                {dimensionName = "realism", dimensionValue = "unrealistic"},
                {dimensionName = "blood-level", dimensionValue = "heavy"},
            },
        },
        {
            name = "violence",
            descriptor = {
                complianceApiSupported = false,
                displayName = "Violence",
                iconUrl = "https://images.rbxcdn.com/violence-icon.svg",
                name = "violence",
            },
            descriptorDimensionUsages = {
                {dimensionName = "intensity", dimensionValue = "mild"},
                {dimensionName = "frequency", dimensionValue = "infrequent"},
            },
        },
    }
    v1 = Dash.joinDeep(
        v1,
        a1 or {}
    )

    if not u15.validateModel(v1) then
        return error("AgeRecommendationDetails mockData is invalid")
    end

    return v1
end

function u15.fromJsonData(a1) -- Line: 140; upvalues: u15 (val), Result (val), Dash (val)
    if not u15.validateModel(a1) then
        return Result.error("AgeRecommendationDetails.fromJsonData expects a valid moderation JSON response")
    end

    return Result.success((Dash.joinDeep(u15.new(), a1)))
end

return u15