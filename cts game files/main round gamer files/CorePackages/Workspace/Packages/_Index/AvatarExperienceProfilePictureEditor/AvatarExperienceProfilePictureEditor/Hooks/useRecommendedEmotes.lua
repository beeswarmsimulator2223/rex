-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useRecommendedEmotes
-- Decompile time: 1.19 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local fetchInternal = require(AvatarExperienceProfilePictureEditor.Api.fetchInternal)
local getEmoteRecommendations = require(AvatarExperienceProfilePictureEditor.Shared.getEmoteRecommendations)
local Enums = require(AvatarExperienceProfilePictureEditor.Common.Enums)

return function() -- Line: 16; upvalues: React (val), getEmoteRecommendations (val), fetchInternal (val), Enums (val)
    local v1, u4 = React.useState({})
    local v2, u9 = React.useState(true)
    local v3, u14 = React.useState(false)

    React.useEffect(
        function()
            -- Line: 21
            -- upvalues: getEmoteRecommendations (upval), fetchInternal (upval), Enums (upval), u4 (val), u9 (val)
            -- upvalues: u14 (val)
            local u0 = false
            local v1 = getEmoteRecommendations.getEmoteRecommendationsUrl()

            ;((fetchInternal(v1, Enums.RequestMethods.GET)):andThen(function(a1)
                -- Line: 26
                -- upvalues: u0 (ref), u4 (upval), getEmoteRecommendations (upval), u9 (upval)
                if u0 then
                    return
                end

                u4(getEmoteRecommendations.parseEmoteRecommendationsResponse(a1.responseBody))
                u9(false)
            end)):catch(function() -- Line: 33; upvalues: u0 (ref), u14 (upval), u9 (upval)
                if u0 then
                    return
                end

                u14(true)
                u9(false)
            end)

            return function() -- Line: 41; upvalues: u0 (ref)
                u0 = true
            end
        end,
        {}
    )

    return {recommendedEmotes = v1, isLoading = v2, hasError = v3}
end