-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useUserAvatarConfigurations
-- Decompile time: 4.42 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local HttpRequest = require(Parent.HttpRequest)
local ProfilePlatformCommon = require(Parent.ProfilePlatformCommon)
local SignalsReact = require(Parent.SignalsReact)
local FFlagRobloxSubscriptionOnboardingSheet = require(Parent.SharedFlags).FFlagRobloxSubscriptionOnboardingSheet
local Constants = require(AvatarExperienceProfilePictureEditor.Constants)

require(AvatarExperienceProfilePictureEditor.Shared.parseCloseupCameraConfig)
require(AvatarExperienceProfilePictureEditor.Common.Enums)

local userAvatarConfigurationsApi = require(AvatarExperienceProfilePictureEditor.Api.userAvatarConfigurationsApi)
local userAvatarConfigurationsCache = require(AvatarExperienceProfilePictureEditor.Api.userAvatarConfigurationsCache)
local ProfileRefreshSignal = ProfilePlatformCommon.Signals.ProfileRefreshSignal
local useSignalState = SignalsReact.useSignalState
local u44 = {
    distanceScale = Constants.DefaultDistanceScale,
    yRotDeg = Constants.DefaultYRotDeg,
    fieldOfViewDeg = Constants.DefaultFieldOfViewDeg,
}
local u51 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 34; upvalues: HttpRequest (val); types: a1: string
        return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
})

return function(a1, a2)
    -- Line: 47
    -- upvalues: userAvatarConfigurationsApi (val), useSignalState (val), ProfileRefreshSignal (val), React (val)
    -- upvalues: u44 (val), FFlagRobloxSubscriptionOnboardingSheet (val), userAvatarConfigurationsCache (val), u51 (val)
    -- types: a1: string?, a2: table?
    local u41, u58, v1
    local u4 = if not a2 then true else a2.listenToProfileRefreshSignal ~= false
    local selectionTypes = if not a2 then
        userAvatarConfigurationsApi.DEFAULT_SELECTION_TYPES
    else
        a2.selectionTypes
    local u13 = useSignalState(ProfileRefreshSignal.getProfileRefreshSignal)
    local u17, u18 = React.useState(0)
    local u22 = React.useRef(0)
    local v2 = {u4, u13}

    React.useEffect(
        function() -- Line: 62; upvalues: u4 (val), u13 (val), u22 (val), u18 (val)
            if not u4 then
                return
            end

            if u22.current < u13 then
                u22.current = u13
                u18(function(a1) -- Line: 68
                    return a1 + 1
                end)
            end
        end,
        v2
    )

    local v3, u36 = React.useState(u44)
    v2, u41 = React.useState(nil)
    local v4, u46 = React.useState(true)

    if not FFlagRobloxSubscriptionOnboardingSheet then
        v1 = false

        function u58(a1) -- Line: 85
        end
    else
        local v5, v6 = React.useState(false)
        v1 = v5
        u58 = v6
    end

    local u62 = React.useRef(false)
    local u66 = React.useRef(nil)
    local u71 = React.useRef(u17)
    local v7 = {a1, u17, selectionTypes}

    React.useEffect(
        function()
            -- Line: 91
            -- upvalues: a1 (val), u62 (val), u66 (val), u71 (val), u17 (val), u36 (val), u44 (upval), u41 (val)
            -- upvalues: u58 (ref), u46 (val), userAvatarConfigurationsCache (upval), u51 (upval), selectionTypes (val)
            local u0 = false

            if a1 == nil then
                u62.current = false
                u66.current = nil
                u71.current = u17

                u36(u44)
                u41(nil)
                u58(false)
                u46(false)

                return
            end

            if u66.current ~= a1 then
                u62.current = false
                u66.current = a1

                u36(u44)
                u41(nil)
                u58(false)
            end

            if u71.current ~= u17 then
                userAvatarConfigurationsCache.invalidate(a1)

                u71.current = u17
            end

            if not u62.current then
                u46(true)
            end

            ;((userAvatarConfigurationsCache.fetchCached(u51, a1, selectionTypes)):andThen(function(a1)
                -- Line: 124
                -- upvalues: u0 (ref), u36 (upval), u41 (upval), u58 (upval), u62 (upval), u46 (upval)
                if u0 then
                    return
                end

                u36(a1.parsed.closeupCameraConfig)
                u41(a1.parsed.profileFrameAssetId)
                u58(false)

                u62.current = true
                u46(false)
            end)):catch(function(a1) -- Line: 135; upvalues: u0 (ref), u58 (upval), u62 (upval), u46 (upval)
                if u0 then
                    return
                end

                u58(true)

                u62.current = true
                u46(false)
            end)

            return function() -- Line: 145; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v7
    )

    return v3, v2, v4, v1
end