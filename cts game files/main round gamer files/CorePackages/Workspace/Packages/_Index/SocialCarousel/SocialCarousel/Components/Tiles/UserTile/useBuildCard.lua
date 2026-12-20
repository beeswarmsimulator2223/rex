-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Tiles.UserTile.useBuildCard
-- Decompile time: 5.15 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local canViewBuild = require(Parent.BuildExperiencePlaytestLaunch.canViewBuild)
local DataHydration = require(Parent.DataHydration)
local Foundation = require(Parent.Foundation)
local GameJoinCard = require(Parent.GameJoinCard)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagMobileGameJoinCardGamepadSupport = require(Parent.SharedFlags).FFlagMobileGameJoinCardGamepadSupport
local useSocialCarouselContext = require(SocialCarousel.Contexts.useSocialCarouselContext)
local isPresenceInBuild = DataHydration.Presence.isPresenceInBuild

return function(a1)
    -- Line: 42
    -- upvalues: useNavigation (val), useSocialCarouselContext (val), useAppPolicy (val), canViewBuild (val)
    -- upvalues: isPresenceInBuild (val), useLocalization (val), Responsive (val)
    -- upvalues: FFlagMobileGameJoinCardGamepadSupport (val), React (val), AppPage (val), Foundation (val)
    -- upvalues: GameJoinCard (val)
    -- types: a1: table
    local u2 = useNavigation()
    local v1 = useSocialCarouselContext()
    local openBuildCardUserId = v1.openBuildCardUserId
    local setOpenBuildCardUserId = v1.setOpenBuildCardUserId
    local setOpenGameJoinCardUserId = v1.setOpenGameJoinCardUserId
    local v2 = v1.openGameJoinCardUserId ~= nil
    local userId = a1.userId
    local u18 = useAppPolicy(canViewBuild)

    if u18 then
        u18 = isPresenceInBuild(a1.presence)
    end

    local u21 = useLocalization({build = "CommonUI.Features.NavBar.Build"})
    local isPhoneOrTablet = true

    if a1.preferredInput ~= Responsive.Input.Touch then
        isPhoneOrTablet = FFlagMobileGameJoinCardGamepadSupport

        if isPhoneOrTablet then
            isPhoneOrTablet = a1.isPhoneOrTablet
        end
    end

    local u38 = isPhoneOrTablet

    if not u38 then
        u38 = a1.preferredInput ~= Responsive.Input.Directional
    end

    local v3 = {userId, setOpenBuildCardUserId}
    local u52 = React.useCallback(
        function() -- Line: 58; upvalues: setOpenBuildCardUserId (val), userId (val)
            setOpenBuildCardUserId(function(a1) -- Line: 59; upvalues: userId (upval); types: a1: string?
                if a1 == userId then
                    return nil
                end

                return a1
            end)
        end,
        v3
    )
    local u66 = false

    if openBuildCardUserId == userId then
        u66 = not u18 or v2
    end

    local v4 = {u66, u52}
    React.useEffect(
        function() -- Line: 64; upvalues: u66 (val), u52 (val)
            if u66 then
                u52()
            end
        end,
        v4
    )

    local u82 = u18

    if u82 then
        u82 = false

        if openBuildCardUserId == userId then
            u82 = not v2
        end
    end

    local v5 = {u2, userId, isPhoneOrTablet, u82, setOpenBuildCardUserId, setOpenGameJoinCardUserId}
    local u112 = React.useCallback(
        function()
            -- Line: 72
            -- upvalues: isPhoneOrTablet (val), u2 (val), AppPage (upval), userId (val), setOpenBuildCardUserId (val)
            -- upvalues: u82 (val), setOpenGameJoinCardUserId (val)
            if isPhoneOrTablet then
                u2.navigate(
                    AppPage.BuildJoinCard,
                    {userId = userId}
                )
                return
            end

            setOpenBuildCardUserId(if not u82 then userId else nil)

            if setOpenGameJoinCardUserId then
                setOpenGameJoinCardUserId(nil)
            end
        end,
        v5
    )

    return React.useMemo(
        function()
            -- Line: 93
            -- upvalues: u18 (val), u38 (val), u112 (val), u21 (val), Foundation (upval), React (upval)
            -- upvalues: GameJoinCard (upval), userId (val), u82 (val), a1 (val), u52 (val)
            return {
                isInBuild = u18,
                canOpen = u38,
                onActivated = u112,
                contextualInfo = if not u18 then
                    nil
                else
                    {text = u21.build, icon = Foundation.Enums.IconName.Nebula},
                popover = if not u18 then
                    nil
                else
                    React.createElement(
                        GameJoinCard.BuildJoinCardPopover,
                        {
                            userId = userId,
                            isOpen = u82,
                            anchorRef = a1.anchorRef,
                            onClose = u52,
                            playerName = a1.playerName,
                        }
                    ),
            }
        end,
        {
            u18,
            u38,
            u112,
            u21.build,
            userId,
            u82,
            a1.anchorRef,
            u52,
            a1.playerName,
        }
    )
end