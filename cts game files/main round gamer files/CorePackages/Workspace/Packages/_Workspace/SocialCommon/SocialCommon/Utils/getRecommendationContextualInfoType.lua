-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.getRecommendationContextualInfoType
-- Decompile time: 1.46 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local RecommendationContextType = require(SocialCommon.Enums.RecommendationContextType)
local ContextualInfoTypes = require(SocialCommon.Enums.ContextualInfoTypes)
local Parent = SocialCommon.Parent
local FFlagShowClassmatesOnPYMK = require(Parent.SharedFlags.FFlagShowClassmatesOnPYMK)

return function(a1)
    -- Line: 13
    -- upvalues: RecommendationContextType (val), ContextualInfoTypes (val), FFlagShowClassmatesOnPYMK (val)
    local contextType = a1.contextType
    local v1 = contextType and contextType.rawValue()

    if v1 == RecommendationContextType.MutualFriends.rawValue() then
        return ContextualInfoTypes.MutualFriends
    end

    if v1 == RecommendationContextType.Frequents.rawValue() then
        return ContextualInfoTypes.Frequents
    end

    if v1 == RecommendationContextType.Contacts.rawValue() then
        return ContextualInfoTypes.Contacts
    end

    if FFlagShowClassmatesOnPYMK and v1 == RecommendationContextType.Classmates.rawValue() then
        return ContextualInfoTypes.Classmates
    end

    return nil
end