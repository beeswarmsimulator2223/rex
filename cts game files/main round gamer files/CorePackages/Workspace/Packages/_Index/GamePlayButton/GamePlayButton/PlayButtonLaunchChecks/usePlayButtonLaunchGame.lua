-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonLaunchChecks.usePlayButtonLaunchGame
-- Decompile time: 11.15 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
require(GamePlayButton.PlayButtonTypes)

local Parent = GamePlayButton.Parent
local React = require(Parent.React)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactAnalytics = RoactServiceTags.RoactAnalytics
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local AppGame = RoactServiceTags.AppGame
local RoactUtils = require(Parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local joinGamePlayButton = DiscoveryAnalytics.Points.joinGamePlayButton
local GameVotesRodux = require(Parent.GameVotesRodux)
local ReasonForNotVoteable = GameVotesRodux.Enums.ReasonForNotVoteable
local ClearUserGameVotes = GameVotesRodux.UserGameVotes.ClearUserGameVotes
local IsVRAppBuild = require(Parent.AppCommonLib).IsVRAppBuild
local SplashScreenManager = require(Parent.SplashScreenManager).SplashScreenManager
local LaunchGame = require(Parent.GameLaunch).LaunchGame
local FFlagDeferInExperienceRbxmDownload = require(Parent.SharedFlags).FFlagDeferInExperienceRbxmDownload
local Dash = require(Parent.Dash)
local GetFFlagLuaAppEnableVirtualEventPlaceId = require(Parent.SharedFlags).GetFFlagLuaAppEnableVirtualEventPlaceId
local FFlagLuaAppEnableStratusStreamingTestOnly = require(Parent.SharedFlags).FFlagLuaAppEnableStratusStreamingTestOnly
local FFlagLuaAppStratusPassUniverseId = require(Parent.SharedFlags).FFlagLuaAppStratusPassUniverseId
local NavigateToRoute = require(Parent.NavigationRodux).Thunks.NavigateToRoute
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local FFlagLuaAppEnablePlayButtonThrottle = require(Parent.SharedFlags).FFlagLuaAppEnablePlayButtonThrottle
local FIntLuaAppPlayButtonThrottleTimeSeconds = require(Parent.SharedFlags).FIntLuaAppPlayButtonThrottleTimeSeconds
local FFlagLuaAppFixLaunchGameSourceParam = require(Parent.SharedFlags).FFlagLuaAppFixLaunchGameSourceParam
local FFlagLuaAppCloudClientPlayButtonOffer = require(Parent.SharedFlags).FFlagLuaAppCloudClientPlayButtonOffer
local FFlagLuaAppPlayButtonShowedMaturityRating = (require(Parent.SharedFlags)).FFlagLuaAppPlayButtonShowedMaturityRating

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 45
    -- upvalues: useRoactService (val), RoactAnalytics (val), AppEventIngestService (val), AppGame (val)
    -- upvalues: useSelector (val), useDispatch (val), FFlagLuaAppEnablePlayButtonThrottle (val), React (val)
    -- upvalues: FIntLuaAppPlayButtonThrottleTimeSeconds (val), GetFFlagLuaAppEnableVirtualEventPlaceId (val)
    -- upvalues: gamePlayIntent (val), joinGamePlayButton (val), FFlagLuaAppCloudClientPlayButtonOffer (val)
    -- upvalues: AppPage (val), FFlagLuaAppStratusPassUniverseId (val), FFlagLuaAppPlayButtonShowedMaturityRating (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateToRoute (val)
    -- upvalues: FFlagLuaAppEnableStratusStreamingTestOnly (val), IsVRAppBuild (val), SplashScreenManager (val)
    -- upvalues: FFlagDeferInExperienceRbxmDownload (val), Dash (val), FFlagLuaAppFixLaunchGameSourceParam (val)
    -- upvalues: LaunchGame (val), ReasonForNotVoteable (val), ClearUserGameVotes (val)
    -- types: a7: table?, a8: boolean?
    local u10 = useRoactService(RoactAnalytics)
    local u13 = useRoactService(AppEventIngestService)
    local u16 = useRoactService(AppGame)
    local u19 = useSelector(function(a1_2) -- Line: 59; upvalues: a1 (val)
        return a1_2.UserGameVotes[a1]
    end)
    local u21 = useDispatch()
    local u27 = if not FFlagLuaAppEnablePlayButtonThrottle then nil else React.useRef(0)
    local useCallback = React.useCallback
    local v1 = {}
    local v2 = if not GetFFlagLuaAppEnableVirtualEventPlaceId() then nil else a2
    local v3 = a7
    v1[1] = u13
    v1[2] = u10
    v1[3] = u16
    v1[4] = u19
    v1[5] = a1
    v1[6] = v2
    v1[7] = a3
    v1[8] = a4
    v1[9] = a5
    v1[10] = v3
    v1[11] = u21
    v1[12] = a6
    v1[13] = if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a8

    return (useCallback(
        function(a1_2, a2_2, a3_2)
            -- Line: 67
            -- upvalues: FFlagLuaAppEnablePlayButtonThrottle (upval), u27 (val)
            -- upvalues: FIntLuaAppPlayButtonThrottleTimeSeconds (upval)
            -- upvalues: GetFFlagLuaAppEnableVirtualEventPlaceId (upval), a2 (val), a3 (val), gamePlayIntent (upval)
            -- upvalues: u13 (val), a4 (val), a1 (val), a7 (ref), joinGamePlayButton (upval), u10 (val), a5 (val)
            -- upvalues: FFlagLuaAppCloudClientPlayButtonOffer (upval), AppPage (upval)
            -- upvalues: FFlagLuaAppStratusPassUniverseId (upval), a6 (val)
            -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (upval), a8 (val), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u21 (val), NavigateToRoute (upval)
            -- upvalues: FFlagLuaAppEnableStratusStreamingTestOnly (upval), IsVRAppBuild (upval)
            -- upvalues: SplashScreenManager (upval), FFlagDeferInExperienceRbxmDownload (upval), Dash (upval)
            -- upvalues: FFlagLuaAppFixLaunchGameSourceParam (upval), LaunchGame (upval), u16 (val), u19 (val)
            -- upvalues: ReasonForNotVoteable (upval), ClearUserGameVotes (upval)
            -- types: a1_2: function?, a2_2: string?
            local cloudClientReservation, v1, v2, v3, v4, v5, v6

            if FFlagLuaAppEnablePlayButtonThrottle then
                v2 = tick()

                if v2 - u27.current < FIntLuaAppPlayButtonThrottleTimeSeconds then
                    return
                end

                u27.current = v2
            end

            if not GetFFlagLuaAppEnableVirtualEventPlaceId() then
                if not GetFFlagLuaAppEnableVirtualEventPlaceId() and not a3 then
                    return
                end

                if a1_2 == nil then
                    v2 = gamePlayIntent
                    v5 = {
                        placeId = if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2,
                        rootPlaceId = tonumber(a3),
                        referralSource = a4,
                        universeId = a1,
                    }
                    v5.launchData = if not a7 then
                        nil
                    else
                        if not a7.launchData then nil else a7.launchData
                    v5.tileType = if not a7 then nil else a7.tileType
                    v5.nativeAdData = if not a7 then nil else a7.nativeAdData
                    v5.actionType = a2_2

                    v2(u13, "PlayButton", v5)
                else
                    a1_2(a2_2)
                end

                joinGamePlayButton(
                    u10.InfluxDb,
                    "gamePlayIntent",
                    {
                        isUniversalApp = true,
                        referralSource = a4,
                        placeId = if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2,
                        ctx = a5,
                        actionType = a2_2,
                    }
                )

                cloudClientReservation = if not FFlagLuaAppCloudClientPlayButtonOffer then
                    nil
                else
                    if not a3_2 then nil else a3_2.cloudClientReservation

                if cloudClientReservation ~= nil then
                    v3 = {}
                    v4 = {name = AppPage.VideoServer}
                    v4.placeId = if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2
                    v4.universeId = if not FFlagLuaAppStratusPassUniverseId then nil else a1
                    v4.launchSource = a6
                    v4.extraParams = a7
                    v4.reservationToken = cloudClientReservation.reservationToken
                    v4.offerKind = cloudClientReservation.offerKind
                    v4.showedMaturityRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then
                        nil
                    else
                        a8 == true
                    v3[1] = v4

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.to(NavigationCommands.fromLegacyPage(v3[#v3]))
                        return
                    end

                    u21(NavigateToRoute(v3))

                    return
                end

                if FFlagLuaAppEnableStratusStreamingTestOnly then
                    v3 = {}
                    v4 = {name = AppPage.VideoServer}
                    v4.placeId = if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2
                    v4.universeId = if not FFlagLuaAppStratusPassUniverseId then nil else a1
                    v4.launchSource = a6
                    v4.extraParams = a7
                    v4.showedMaturityRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then
                        nil
                    else
                        a8 == true
                    v3[1] = v4

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.to(NavigationCommands.fromLegacyPage(v3[#v3]))
                        return
                    end

                    u21(NavigateToRoute(v3))

                    return
                end

                if IsVRAppBuild() then
                    SplashScreenManager.initialize(36)
                    wait(0.3)
                end

                if FFlagDeferInExperienceRbxmDownload then
                    a7 = Dash.join(
                        a7 or {},
                        {universeId = a1}
                    )
                end

                if not FFlagLuaAppFixLaunchGameSourceParam then
                    v3 = LaunchGame
                    v6 = a7
                    v1 = if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a8 == true

                    v3(if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2, a6, v6, u16, nil, nil, v1)
                else
                    v3 = LaunchGame
                    v6 = a7
                    v1 = if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a8 == true

                    v3(if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2, a4, v6, u16, a6, nil, v1)
                end

                if u19 and u19.reasonForNotVoteable == ReasonForNotVoteable.PlayGame then
                    u21(ClearUserGameVotes(a1))
                end

                return
            end

            if a2 and a3 then
                if not GetFFlagLuaAppEnableVirtualEventPlaceId() and not a3 then
                    return
                end

                if a1_2 == nil then
                    v2 = gamePlayIntent
                    v5 = {
                        placeId = if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2,
                        rootPlaceId = tonumber(a3),
                        referralSource = a4,
                        universeId = a1,
                    }
                    v5.launchData = if not a7 then
                        nil
                    else
                        if not a7.launchData then nil else a7.launchData
                    v5.tileType = if not a7 then nil else a7.tileType
                    v5.nativeAdData = if not a7 then nil else a7.nativeAdData
                    v5.actionType = a2_2

                    v2(u13, "PlayButton", v5)
                else
                    a1_2(a2_2)
                end

                joinGamePlayButton(
                    u10.InfluxDb,
                    "gamePlayIntent",
                    {
                        isUniversalApp = true,
                        referralSource = a4,
                        placeId = if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2,
                        ctx = a5,
                        actionType = a2_2,
                    }
                )

                cloudClientReservation = if not FFlagLuaAppCloudClientPlayButtonOffer then
                    nil
                else
                    if not a3_2 then nil else a3_2.cloudClientReservation

                if cloudClientReservation ~= nil then
                    v3 = {}
                    v4 = {name = AppPage.VideoServer}
                    v4.placeId = if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2
                    v4.universeId = if not FFlagLuaAppStratusPassUniverseId then nil else a1
                    v4.launchSource = a6
                    v4.extraParams = a7
                    v4.reservationToken = cloudClientReservation.reservationToken
                    v4.offerKind = cloudClientReservation.offerKind
                    v4.showedMaturityRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then
                        nil
                    else
                        a8 == true
                    v3[1] = v4

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.to(NavigationCommands.fromLegacyPage(v3[#v3]))
                        return
                    end

                    u21(NavigateToRoute(v3))

                    return
                end

                if FFlagLuaAppEnableStratusStreamingTestOnly then
                    v3 = {}
                    v4 = {name = AppPage.VideoServer}
                    v4.placeId = if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2
                    v4.universeId = if not FFlagLuaAppStratusPassUniverseId then nil else a1
                    v4.launchSource = a6
                    v4.extraParams = a7
                    v4.showedMaturityRating = if not FFlagLuaAppPlayButtonShowedMaturityRating then
                        nil
                    else
                        a8 == true
                    v3[1] = v4

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.to(NavigationCommands.fromLegacyPage(v3[#v3]))
                        return
                    end

                    u21(NavigateToRoute(v3))

                    return
                end

                if IsVRAppBuild() then
                    SplashScreenManager.initialize(36)
                    wait(0.3)
                end

                if FFlagDeferInExperienceRbxmDownload then
                    a7 = Dash.join(
                        a7 or {},
                        {universeId = a1}
                    )
                end

                if not FFlagLuaAppFixLaunchGameSourceParam then
                    v3 = LaunchGame
                    v6 = a7
                    v1 = if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a8 == true

                    v3(if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2, a6, v6, u16, nil, nil, v1)
                else
                    v3 = LaunchGame
                    v6 = a7
                    v1 = if not FFlagLuaAppPlayButtonShowedMaturityRating then nil else a8 == true

                    v3(if not GetFFlagLuaAppEnableVirtualEventPlaceId() then a3 else a2, a4, v6, u16, a6, nil, v1)
                end

                if u19 and u19.reasonForNotVoteable == ReasonForNotVoteable.PlayGame then
                    u21(ClearUserGameVotes(a1))
                end
            end
        end,
        v1
    ))
end