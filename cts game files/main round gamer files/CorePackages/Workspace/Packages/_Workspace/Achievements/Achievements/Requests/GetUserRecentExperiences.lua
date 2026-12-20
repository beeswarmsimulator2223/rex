-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Achievements.Achievements.Requests.GetUserRecentExperiences
-- Decompile time: 2.05 ms

local Parent = script:FindFirstAncestor("Achievements").Parent
local Promise = require(Parent.Promise)
local Dash = require(Parent.Dash)
local MakeOmniRecommendationsRequest = require(Parent.GraphQlShared).MakeOmniRecommendationsRequest

return function(a1, a2)
    -- Line: 44
    -- upvalues: MakeOmniRecommendationsRequest (val), Promise (val), Dash (val)
    -- types: a2: number?
    return (MakeOmniRecommendationsRequest(
        a1,
        "Home",
        "0",
        nil,
        nil,
        nil,
        {(tostring(100000003))}
    )):andThen(function(a1) -- Line: 47; upvalues: Promise (upval), Dash (upval)
        local recommendationList

        if a1.responseBody == nil then
            return Promise.reject("Response has no body.")
        end

        local sorts = a1.responseBody.sorts

        if not sorts then
            return Promise.reject("Response has no sorts.")
        end

        local v1 = {}

        for k, v in pairs(sorts) do
            if v.topicId == 100000003 then
                recommendationList = v.recommendationList

                if not recommendationList then
                    return Promise.reject("No recommendation list found in sorts.")
                end

                v1 = recommendationList
                break
            end
        end

        local v2 = #v1

        if not Dash.find(
            v1,
            function(a1) -- Line: 73
                local v1

                if a1.contentId == game.GameId then
                    v1 = true
                else
                    v1 = false
                end

                return v1
            end
        ) then
            v2 = v2 + 1
        end

        return Promise.resolve(v2)
    end)
end