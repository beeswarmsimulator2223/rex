-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Experiences.ExperiencesContainer
-- Decompile time: 5.49 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Enums = require(ProfilePlatform.Common.Enums)
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local NetworkingGames = require(ProfilePlatform.Networking.NetworkingGames)
local Experiences = require(ProfilePlatform.Components.Experiences.Experiences)
local ExperiencesSkeleton = require(ProfilePlatform.Components.Experiences.ExperiencesSkeleton)
local FetchGameVotes = require(Parent.GameVotesRodux).GameVotes.FetchGameVotes
local myRoduxNetworkingImpl = require(ProfilePlatform.Networking.myRoduxNetworkingImpl)
local FFlagEnableCommunityProfileLoadingSkeletons = require(ProfilePlatform.Flags.FFlagEnableCommunityProfileLoadingSkeletons)
local u65 = {}

return function(a1)
    -- Line: 38
    -- upvalues: useProfileJsonComponent (val), Enums (val), React (val)
    -- upvalues: FFlagEnableCommunityProfileLoadingSkeletons (val), u65 (val), Cryo (val), useDispatch (val)
    -- upvalues: NetworkingGames (val), FetchGameVotes (val), myRoduxNetworkingImpl (val), useSelector (val)
    -- upvalues: getDeepValue (val), ExperiencesSkeleton (val), Experiences (val)
    -- types: a1: table
    local v1 = useProfileJsonComponent(Enums.Components.Experiences)
    local v2, u14 = React.useState(not not FFlagEnableCommunityProfileLoadingSkeletons)
    local experiences = v1.experiences

    if not experiences then
        experiences = u65
    end

    local v3 = {experiences}
    local u24 = React.useMemo(
        function() -- Line: 44; upvalues: Cryo (upval), experiences (val)
            return Cryo.List.map(
                experiences,
                function(a1, a2) -- Line: 45
                    return (tostring(a1.universeId))
                end
            )
        end,
        v3
    )
    local u26 = useDispatch()
    local v4 = {u24}

    React.useEffect(
        function()
            -- Line: 52
            -- upvalues: Cryo (upval), u24 (val), u26 (val), NetworkingGames (upval)
            -- upvalues: FFlagEnableCommunityProfileLoadingSkeletons (upval), u14 (val), FetchGameVotes (upval)
            -- upvalues: myRoduxNetworkingImpl (upval)
            if Cryo.isEmpty(u24) then
                if FFlagEnableCommunityProfileLoadingSkeletons then
                    u14(false)
                end

                return
            end

            ;(u26(NetworkingGames.GetExperiencesDetails.API(u24)):catch(function(a1) -- Line: 55
            end)):finally(function()
                -- Line: 58
                -- upvalues: FFlagEnableCommunityProfileLoadingSkeletons (upval), u14 (upval)
                if FFlagEnableCommunityProfileLoadingSkeletons then
                    u14(false)
                end
            end)

            for i, j in u24 do
                u26(FetchGameVotes.Fetch(myRoduxNetworkingImpl, j)):catch(function(a1) -- Line: 64
                end)
            end
        end,
        v4
    )

    local u36 = useSelector(function(a1) -- Line: 74; upvalues: getDeepValue (upval), u65 (upval)
        return getDeepValue(a1, "ProfilePlatform.Games.byGameId") or u65
    end)
    local v5 = {u24, u36}
    local v6 = React.useMemo(
        function() -- Line: 78; upvalues: u24 (val), u36 (val)
            local v1 = {}

            for i, j in u24 do
                if u36[j] then
                    table.insert(v1, u36[j])
                end
            end

            return v1
        end,
        v5
    )

    if FFlagEnableCommunityProfileLoadingSkeletons and v2 then
        return React.createElement(
            ExperiencesSkeleton,
            {layoutOrder = a1.layoutOrder, numSkeletons = #experiences}
        )
    end

    if #v6 == 0 then
        return nil
    end

    return React.createElement(
        Experiences,
        {layoutOrder = a1.layoutOrder, experienceDetails = v6}
    )
end