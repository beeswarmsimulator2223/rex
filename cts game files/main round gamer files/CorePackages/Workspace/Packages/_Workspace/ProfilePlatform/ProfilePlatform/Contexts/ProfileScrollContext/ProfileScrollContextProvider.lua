-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Contexts.ProfileScrollContext.ProfileScrollContextProvider
-- Decompile time: 8.14 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useTopBarHeight = (require(Parent.RobloxAppHooks)).useTopBarHeight
local PeekViewState = require(Parent.PeekView).PeekViewState
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local FFlagFixCommunityProfileWideCoverLayout = require(ProfilePlatform.Flags.FFlagFixCommunityProfileWideCoverLayout)
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local ProfileScrollContext = require(script.Parent.ProfileScrollContext)

return function(a1)
    -- Line: 19
    -- upvalues: useProfileFormFactor (val), React (val), Enums (val), FFlagProfileInspectAvatarSlideIn (val)
    -- upvalues: FFlagProfileInspectAvatarShopChip (val), FFlagProfilePlatformSeededPymk (val), PeekViewState (val)
    -- upvalues: useTopBarHeight (val), FFlagFixCommunityProfileWideCoverLayout (val), ProfileScrollContext (val)
    -- types: a1: table
    local u2 = useProfileFormFactor()
    local u13, u14 = React.useState(if u2.formFactor ~= Enums.ProfileFormFactor.PeekView then 1 else 0)
    local u37 = nil
    local u26 = nil

    if FFlagProfileInspectAvatarSlideIn or FFlagProfileInspectAvatarShopChip then
        local v1, v2 = React.useState(false)
        u26 = v2
        local isFullView = true

        if u2.formFactor == Enums.ProfileFormFactor.PeekView then
            isFullView = u2.isFullView or v1
        end

        u37 = isFullView
    end

    local u47 = nil
    local u48 = nil
    local u54 = nil

    if FFlagProfilePlatformSeededPymk then
        local v3, v4 = React.useState(nil)
        u47 = v3
        u48 = v4
        u54 = React.useCallback(
            function() -- Line: 36; upvalues: u48 (ref), PeekViewState (upval)
                u48(function(a1) -- Line: 37; upvalues: PeekViewState (upval)
                    if a1 == PeekViewState.Brief then
                        return PeekViewState.Full
                    end

                    return a1
                end)
            end,
            {}
        )
    end

    local u58, u59 = React.useState(0)
    local u61 = useTopBarHeight()
    local v5 = {u61, u58, u2}
    local u72 = React.useMemo(
        function()
            -- Line: 46
            -- upvalues: FFlagFixCommunityProfileWideCoverLayout (upval), u2 (val), Enums (upval), u61 (val), u58 (val)
            local v1 = if not FFlagFixCommunityProfileWideCoverLayout then
                if not u2.isFullView then u61 else 0
            else
                if u2.isFullView then
                    0
                else
                    if u2.formFactor ~= Enums.ProfileFormFactor.Wide then u61 else 0

            if u2.formFactor == Enums.ProfileFormFactor.PeekView and not u2.isFullView then
                v1 = v1 + 25
            end

            return (math.max(v1 - u58, 0))
        end,
        v5
    )
    local useMemo_2 = React.useMemo
    local v6 = {}
    local v7 = u37
    local v8 = u26
    v6[1] = u72
    v6[2] = u59
    v6[3] = u13
    v6[4] = u14
    v6[5] = v7
    v6[6] = v8
    v6[7] = if not FFlagProfilePlatformSeededPymk then nil else u47
    v6[8] = if not FFlagProfilePlatformSeededPymk then nil else u48
    v6[9] = if not FFlagProfilePlatformSeededPymk then nil else u54

    return (React.createElement(
        ProfileScrollContext.Provider,
        {
            value = useMemo_2(
                function()
                    -- Line: 68
                    -- upvalues: u72 (val), u59 (val), u13 (val), u14 (val), FFlagProfileInspectAvatarSlideIn (upval)
                    -- upvalues: FFlagProfileInspectAvatarShopChip (upval), u37 (ref), u26 (ref)
                    -- upvalues: FFlagProfilePlatformSeededPymk (upval), u47 (ref), u48 (ref), u54 (ref)
                    local v1 = {
                        scrollY = u72,
                        setAbsoluteYPosition = u59,
                        peekViewOpenPercent = u13,
                        setPeekViewOpenPercent = u14,
                    }
                    v1.isPeekViewFullyOpen = if FFlagProfileInspectAvatarSlideIn then
                        u37
                    else
                        if not FFlagProfileInspectAvatarShopChip then nil else u37
                    v1.setIsPeekViewFullyOpen = if FFlagProfileInspectAvatarSlideIn then
                        u26
                    else
                        if not FFlagProfileInspectAvatarShopChip then nil else u26
                    v1.peekViewState = if not FFlagProfilePlatformSeededPymk then nil else u47
                    v1.setPeekViewState = if not FFlagProfilePlatformSeededPymk then nil else u48
                    v1.requestFullView = if not FFlagProfilePlatformSeededPymk then nil else u54

                    return v1
                end,
                v6
            ),
        },
        a1.children
    ))
end