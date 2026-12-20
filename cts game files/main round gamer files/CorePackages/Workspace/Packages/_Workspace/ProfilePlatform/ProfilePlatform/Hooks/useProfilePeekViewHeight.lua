-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useProfilePeekViewHeight
-- Decompile time: 5.59 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local Constants = require(ProfilePlatform.Common.Constants)
local Enums = require(ProfilePlatform.Common.Enums)
local useAboutSectionHeight = require(ProfilePlatform.Hooks.useAboutSectionHeight)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local useCurrentlyPlayingSectionHeight = require(ProfilePlatform.Hooks.useCurrentlyPlayingSectionHeight)
local FFlagProfilePlatformAddCurrentlyPlaying = require(ProfilePlatform.Flags.FFlagProfilePlatformAddCurrentlyPlaying)

return function(a1, a2)
    -- Line: 19
    -- upvalues: useTokens (val), useDynamicSizeMargin (val), useProfileJsonComponent (val), Enums (val), React (val)
    -- upvalues: useAboutSectionHeight (val), FFlagProfilePlatformAddCurrentlyPlaying (val)
    -- upvalues: useCurrentlyPlayingSectionHeight (val), Constants (val)
    -- types: a1: number, a2: boolean
    local u3 = useTokens()
    local v1 = useDynamicSizeMargin()
    local u11 = useProfileJsonComponent(Enums.Components.About)
    local useMemo = React.useMemo
    local v2 = {u11, u11.description}
    local u23 = useAboutSectionHeight(
        useMemo(
            function() -- Line: 25; upvalues: u11 (val)
                return u11.description
            end,
            v2
        ),
        a1,
        v1
    )
    local u37 = nil

    if FFlagProfilePlatformAddCurrentlyPlaying then
        u37 = useCurrentlyPlayingSectionHeight((useProfileJsonComponent(Enums.Components.CurrentlyPlaying)))
    end

    return (React.useMemo(
        function()
            -- Line: 40
            -- upvalues: Constants (upval), u3 (val), a2 (val), u23 (val)
            -- upvalues: FFlagProfilePlatformAddCurrentlyPlaying (upval), u37 (ref), a1 (val)
            local v1 = Constants.AVATAR_HEADSHOT_HEIGHT / 2 + u3.Gap.Large
            local v2 = if not a2 then
                0
            else
                Constants.CONTEXTUAL_INFORMATION_HEIGHT + u3.Gap.XXLarge
            local SOCIAL_ROW_HEIGHT = Constants.SOCIAL_ROW_HEIGHT
            local CTA_BUTTON_HEIGHT = Constants.CTA_BUTTON_HEIGHT
            local v3 = (if u23 == 0 then 0 else u3.Gap.XXLarge) + 10

            if FFlagProfilePlatformAddCurrentlyPlaying then
                v3 = v3 + (if u37 == 0 then 0 else u3.Gap.XXLarge)
            end

            local v4 = a1 * 0.75 + v1 + v2 + SOCIAL_ROW_HEIGHT + u23 + CTA_BUTTON_HEIGHT
                + v3

            return v4 + (if not FFlagProfilePlatformAddCurrentlyPlaying then 0 else u37)
        end,
        {a1, a2, u23, u37 or 0}
    ))
end