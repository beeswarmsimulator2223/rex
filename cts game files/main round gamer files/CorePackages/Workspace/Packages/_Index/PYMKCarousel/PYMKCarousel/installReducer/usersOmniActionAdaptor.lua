-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.installReducer.usersOmniActionAdaptor
-- Decompile time: 1.05 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)
local SocialCommon = dependencies.SocialCommon
local RoduxUsers = dependencies.RoduxUsers
local transformOmniRecommendationsToActions = require(script.Parent.transformOmniRecommendationsToActions)

require(PYMKCarousel.Common.OmniTypes)

local ContextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes

local function u21(a1) -- Line: 10; upvalues: ContextualInfoTypes (val), RoduxUsers (val)
    local v1

    if a1.contextType ~= ContextualInfoTypes.Contacts then
        v1 = {
            id = tostring(a1.userId),
            username = a1.userName,
            displayName = a1.displayName,
        }
    else
        v1 = {}
        local ContactId = a1.ContactId or tostring(a1.userId)
        v1.id = ContactId
        v1.username = a1.ContactName or ""
        v1.displayName = a1.ContactName or ""
    end

    return RoduxUsers.Actions.UserUpdated(v1)
end

return function(a1) -- Line: 25; upvalues: transformOmniRecommendationsToActions (val), u21 (val)
    return {
        AddContentMetadata = function(a1) -- Line: 27
            return {a1}
        end,
        AddOmniRecommendations = function(a1_2) -- Line: 32; upvalues: transformOmniRecommendationsToActions (upval), a1 (val), u21 (upval)
            return transformOmniRecommendationsToActions(
                a1_2.recommendations or {},
                a1,
                u21
            )
        end,
    }
end