-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.ContextualInformation.ContextualInformationContainer
-- Decompile time: 4.66 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useEffectOnMount = RoactUtils.Hooks.useEffectOnMount
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local Enums = require(ProfilePlatform.Common.Enums)
local HorizontalPageMargin = require(Parent.UIBlox).App.Container.HorizontalPageMargin
local NetworkingGames = require(ProfilePlatform.Networking.NetworkingGames)
local ContextualGeneric = require(script.Parent.ContextualGeneric)
local ContextualPresence = require(script.Parent.ContextualPresence)
local ContextualMutualFriends = require(script.Parent.ContextualMutualFriends)
local ContextualPlayedTogether = require(script.Parent.ContextualPlayedTogether)
local FFlagRemoveMutualFriendsContextualInfo = require(ProfilePlatform.Flags.FFlagRemoveMutualFriendsContextualInfo)

return function(a1)
    -- Line: 39
    -- upvalues: useProfileWrapperContext (val), useProfileJsonComponent (val), Enums (val), useDispatch (val)
    -- upvalues: useEffectOnMount (val), NetworkingGames (val), useSelector (val), getDeepValue (val), React (val)
    -- upvalues: ContextualPresence (val), FFlagRemoveMutualFriendsContextualInfo (val), ContextualMutualFriends (val)
    -- upvalues: ContextualPlayedTogether (val), ContextualGeneric (val), HorizontalPageMargin (val)
    -- types: a1: table
    local v1
    local sourceInfo = useProfileWrapperContext().sourceInfo
    local v2 = useProfileJsonComponent(Enums.Components.UserProfileHeader) or {}
    local contextualInformation = v2.contextualInformation
    local context = contextualInformation.context
    local contextDetails = contextualInformation.contextDetails
    local sourceUniverseId = if context ~= Enums.ContextualTypes.SentFromExperience then
        if context ~= Enums.ContextualTypes.PlayedTogether then
            nil
        else
            contextDetails[context].mostFrequentUniverseId
    else
        contextDetails[context].sourceUniverseId
    local u26 = useDispatch()

    useEffectOnMount(function()
        -- Line: 57
        -- upvalues: context (val), Enums (upval), u26 (val), NetworkingGames (upval), sourceUniverseId (val)
        if context == Enums.ContextualTypes.SentFromExperience
            or context == Enums.ContextualTypes.PlayedTogether then
            u26(
                NetworkingGames.GetExperiencesDetails.API({sourceUniverseId})
            ):catch(function(a1) -- Line: 62
            end)
        end
    end)

    local v3 = useSelector(function(a1) -- Line: 66; upvalues: getDeepValue (upval), sourceUniverseId (val)
        return getDeepValue(a1, (("ProfilePlatform.Games.byGameId.%*.name"):format((tostring(sourceUniverseId)))))
            or ""
    end)
    local v4 = getDeepValue(sourceInfo, "contextualOverride.icon")
    local v5 = getDeepValue(sourceInfo, "contextualOverride.text")

    if context == Enums.ContextualTypes.Presence then
        v1 = React.createElement(ContextualPresence)
    elseif FFlagRemoveMutualFriendsContextualInfo then
        v1 = if context ~= Enums.ContextualTypes.PlayedTogether then
            React.createElement(
                ContextualGeneric,
                {
                    contextualType = context,
                    experienceName = v3,
                    iconOverride = v4,
                    textOverride = v5,
                }
            )
        else
            React.createElement(
                ContextualPlayedTogether,
                {experienceName = v3}
            )
    elseif context == Enums.ContextualTypes.MutualFriends then
        local v6 = contextDetails[context]
        v1 = React.createElement(
            ContextualMutualFriends,
            {mutualFriends = v6.mutualFriends, mutualFriendsCount = v6.mutualFriendsCount}
        )
    else
        v1 = if context ~= Enums.ContextualTypes.PlayedTogether then
            React.createElement(
                ContextualGeneric,
                {
                    contextualType = context,
                    experienceName = v3,
                    iconOverride = v4,
                    textOverride = v5,
                }
            )
        else
            React.createElement(
                ContextualPlayedTogether,
                {experienceName = v3}
            )
    end

    return React.createElement(
        HorizontalPageMargin,
        {
            useAutomaticSizing = true,
            backgroundTransparency = 1,
            size = a1.size,
            layoutOrder = a1.layoutOrder,
        },
        {contextualInformation = v1}
    )
end