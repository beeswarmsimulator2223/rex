-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Party.usePartyIcon
-- Decompile time: 4.30 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local RoactUtils = require(CorePackages.Workspace.Packages.RoactUtils)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local getColorFromUserId = require(CorePackages.Workspace.Packages.SquadsCore.getColorFromUserId)
local useLastActiveParticipant = CrossExperienceVoice.Hooks.useLastActiveParticipant
local useSequentialAnimation = CrossExperienceVoice.Hooks.useSequentialAnimation
local usePrevious = RoactUtils.Hooks.usePrevious
local getStandardSizeAvatarHeadShotRbxthumb = require(CorePackages.Workspace.Packages.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local u48 = game:DefineFastInt("PartyVoiceTopbarActivityIndicatorAnimationMs", 50)
local u54 = game:DefineFastInt("PartyVoiceTopbarActivityIndicatorDebounceMs", 50)
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice

function createAnimations(a1, a2) -- Line: 32; upvalues: u48 (val); types: a1: number, a2: number
    return {
        ICON_OUT_ANIMATION = {value = 0, durationInMs = u48, easingStyle = Enum.EasingStyle.Linear},
        ICON_IN_ANIMATION = {value = a1, durationInMs = u48, easingStyle = Enum.EasingStyle.Linear},
        AVATAR_IN_ANIMATION = {value = a2, durationInMs = u48, easingStyle = Enum.EasingStyle.Linear},
        AVATAR_OUT_ANIMATION = {value = 0, durationInMs = u48, easingStyle = Enum.EasingStyle.Linear},
    }
end

function getDisplayImage(a1, a2)
    -- Line: 57
    -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (val), getColorFromUserId (val)
    -- types: a1: number, a2: string
    return {
        thumbnail = if a1 == -1 then a2 else getStandardSizeAvatarHeadShotRbxthumb((tostring(a1))),
        backgroundColor = if a1 == -1 then nil else getColorFromUserId(a1),
    }
end

function usePartyIcon(a1, a2, a3)
    -- Line: 64
    -- upvalues: GetFFlagEnableCrossExpVoice (val), useLastActiveParticipant (val), usePrevious (val), React (val)
    -- upvalues: useSequentialAnimation (val), CrossExperienceVoice (val), u54 (val)
    -- types: a1: number, a2: number, a3: string
    local userId, v1

    if not GetFFlagEnableCrossExpVoice() then
        v1 = React.createBinding(a1)
        return {image = getDisplayImage(-1, a3), size = v1}
    end

    v1 = useLastActiveParticipant()

    if not v1 then
        userId = -1
    else
        userId = v1.userId

        if not userId then
            userId = -1
        end
    end

    local u12 = usePrevious(userId)
    local v2, u22 = React.useState(getDisplayImage(userId, a3))
    local v3, u33 = useSequentialAnimation(if userId ~= -1 then a2 else a1)
    local v4 = {a1, a2}
    local u42 = React.useMemo(
        function() -- Line: 75; upvalues: a1 (val), a2 (val)
            return createAnimations(a1, a2)
        end,
        v4
    )
    local v5 = {a3, u22}
    local u51 = React.useCallback(
        function(a1) -- Line: 79; upvalues: u22 (val), a3 (val); types: a1: number
            u22(function(a1_2) -- Line: 80; upvalues: a1 (val), a3 (upval)
                local v1 = getDisplayImage(a1, a3)

                if a1_2.thumbnail == v1.thumbnail
                    and a1_2.backgroundColor == v1.backgroundColor then
                    return a1_2
                end

                return v1
            end)
        end,
        v5
    )
    local u56 = React.useMemo(
        function() -- Line: 93; upvalues: CrossExperienceVoice (upval), u33 (val), u54 (upval)
            return CrossExperienceVoice.Utils.debounce(
                function(a1, a2) -- Line: 95; upvalues: u33 (upval); types: a1: table, a2: function
                    u33(a1, a2)
                end,
                u54
            )
        end,
        {}
    )
    local v6 = {userId, u51, u56, u42}

    React.useEffect(
        function() -- Line: 103; upvalues: u12 (val), userId (val), u56 (val), u42 (val), u51 (val), u33 (val)
            if u12 ~= nil and userId ~= u12 then
                u56.cancel()

                if userId == -1 then
                    u56.call(
                        {u42.AVATAR_OUT_ANIMATION, u42.ICON_IN_ANIMATION},
                        function() -- Line: 110; upvalues: u51 (upval)
                            u51(-1)
                        end
                    )
                    return
                end

                if u12 == -1 then
                    u33(
                        {u42.ICON_OUT_ANIMATION, u42.AVATAR_IN_ANIMATION},
                        function() -- Line: 118; upvalues: u51 (upval), userId (upval)
                            u51(userId)
                        end
                    )
                    return
                end

                u51(userId)

                return
            end

            u51(userId)
        end,
        v6
    )

    return {image = v2, size = v3}
end

return usePartyIcon