-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.FriendsRecommendations.mapSduiFriendRecommendationsFromProto
-- Decompile time: 1.69 ms

require(script.Parent.SduiFriendRecommendationTypes)

local SduiRecommendationType = require(script.Parent.SduiRecommendationType)

local function mapRecommendationTypeFromProto(a1) -- Line: 6; upvalues: SduiRecommendationType (val)
    if a1 ~= "RECOMMENDATION_TYPE_USER" and a1 ~= SduiRecommendationType.User then
        if a1 ~= "RECOMMENDATION_TYPE_CONTACT" and a1 ~= SduiRecommendationType.Contact then
            return SduiRecommendationType.Invalid
        end

        return SduiRecommendationType.Contact
    end

    return SduiRecommendationType.User
end

return function(a1) -- Line: 16; upvalues: SduiRecommendationType (val); types: a1: table
    local Invalid, recommendationType, v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = table.clone(j)
        recommendationType = v1.recommendationType
        Invalid = if recommendationType == "RECOMMENDATION_TYPE_USER" then
            SduiRecommendationType.User
        else
            if recommendationType ~= SduiRecommendationType.User then
                if recommendationType == "RECOMMENDATION_TYPE_CONTACT" then
                    SduiRecommendationType.Contact
                else
                    if recommendationType ~= SduiRecommendationType.Contact then
                        SduiRecommendationType.Invalid
                    else
                        SduiRecommendationType.Contact
            else
                SduiRecommendationType.User
        v1.recommendationType = Invalid
        v2[i] = v1
    end

    return v2
end