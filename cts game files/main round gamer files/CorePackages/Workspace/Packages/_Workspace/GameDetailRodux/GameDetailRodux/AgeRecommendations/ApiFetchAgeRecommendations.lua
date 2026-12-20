-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.AgeRecommendations.ApiFetchAgeRecommendations
-- Decompile time: 4.06 ms

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local Parent = GameDetailRodux.Parent
local Logging = require(Parent.AppCommonLib).Logging
local Promise = require(Parent.Promise)
local AgeRecommendationDetails = require(GameDetailRodux.AgeRecommendations.AgeRecommendationDetails)
local PerformFetch = require(Parent.Http).PerformFetch
local SetNetworkingErrorToast = require(Parent.RobloxAppToastsRodux).Thunks.SetNetworkingErrorToast
local SetAgeRecommendation = require(GameDetailRodux.AgeRecommendations.SetAgeRecommendation)
local SetAgeRecommendationHeaders = require(GameDetailRodux.AgeRecommendations.SetAgeRecommendationHeaders)
local GetAgeRecommendation = require(GameDetailRodux.AgeRecommendations.GetAgeRecommendation)
local v1 = {}

local function fetchKeymapper(a1) -- Line: 17
    return "luaapp.experience_guidelines.get-age-guidelines" .. a1
end

function v1.Fetch(a1, a2)
    -- Line: 21
    -- upvalues: PerformFetch (val), GetAgeRecommendation (val), AgeRecommendationDetails (val), Logging (val)
    -- upvalues: Promise (val), SetAgeRecommendation (val), SetAgeRecommendationHeaders (val)
    -- upvalues: SetNetworkingErrorToast (val)
    -- types: a2: string
    return PerformFetch.Single(
        "luaapp.experience_guidelines.get-age-guidelines" .. a2,
        function(a1_2)
            -- Line: 22
            -- upvalues: GetAgeRecommendation (upval), a1 (val), a2 (val), AgeRecommendationDetails (upval)
            -- upvalues: Logging (upval), Promise (upval), SetAgeRecommendation (upval)
            -- upvalues: SetAgeRecommendationHeaders (upval), SetNetworkingErrorToast (upval)
            return (GetAgeRecommendation(a1, a2)):andThen(
                function(a1)
                    -- Line: 23
                    -- upvalues: AgeRecommendationDetails (upval), Logging (upval), a2 (upval), Promise (upval)
                    -- upvalues: a1_2 (val), SetAgeRecommendation (upval), SetAgeRecommendationHeaders (upval)
                    local responseBody = a1.responseBody

                    if responseBody == nil then
                        Logging.warn("Response from GetAgeRecommendation is malformed!")
                        return Promise.reject({HttpError = Enum.HttpError.OK})
                    end

                    local v1, v2 = AgeRecommendationDetails.fromJsonData(responseBody.ageRecommendationDetails):unwrap()

                    if v1 == false then
                        Logging.warn("Failed to parse AgeRecommendationDetails for `" .. a2 .. "`")
                        return Promise.reject(a1)
                    end

                    a1_2:dispatch((SetAgeRecommendation(a2, v2)))
                    a1_2:dispatch((SetAgeRecommendationHeaders(responseBody.headerDisplayName, responseBody.headerDisplayNameShort)))

                    return Promise.resolve(a1)
                end,
                function(a1) -- Line: 46; upvalues: a1_2 (val), SetNetworkingErrorToast (upval), Promise (upval)
                    a1_2:dispatch((SetNetworkingErrorToast(a1)))
                    return Promise.reject(a1)
                end
            )
        end
    )
end

function v1.GetFetchingStatus(a1, a2) -- Line: 53; upvalues: PerformFetch (val)
    return PerformFetch.GetStatus(a1, "luaapp.experience_guidelines.get-age-guidelines" .. a2)
end

return v1