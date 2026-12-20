-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.MomentsCarouselMediaProvider
-- Decompile time: 12.94 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local ContentProvider = game:GetService("ContentProvider")
local UserInputService = game:GetService("UserInputService")
local u26 = nil

pcall(function() -- Line: 10; upvalues: u26 (ref)
    u26 = game:GetService("AppLifecycleObserverService")
end)

local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local enableAudioPlaybackInApp = require(Parent.MediaPlayback).enableAudioPlaybackInApp
local MomentsCommon = require(Parent.MomentsCommon)
local Media = MomentsCommon.Media
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities

require(Parent.DataHydration.MomentsStoreTypes)

local ToMediaItem = require(Parent.Moments.ToMediaItem)
local FFlagProfileMomentSceneOutfitPoster = (require(Parent.SharedFlags)).FFlagProfileMomentSceneOutfitPoster
local useSignalState = SignalsReact.useSignalState

local function shouldPauseWhenAppHidden() -- Line: 50; upvalues: UserInputService (val)
    return (UserInputService:GetDeviceType()) ~= Enum.DeviceType.Desktop
end

local function defaultCreateCoordinator(a1, a2)
    -- Line: 54
    -- upvalues: enableAudioPlaybackInApp (val), CoreGui (val), RunService (val), ContentProvider (val), Media (val)
    -- types: a2: number?
    enableAudioPlaybackInApp()

    local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
    AudioDeviceOutput.Name = "ProfileMomentsAudioOutput"
    AudioDeviceOutput.Parent = CoreGui
    local Folder = Instance.new("Folder")

    if Folder ~= nil then
        Folder.Name = "ProfileMomentsMediaHost"
        Folder.Parent = CoreGui
    end

    local u33 = Media.createMediaPreloadCoordinator(
        a1,
        Media.selectPreloadPolicy(),
        Media.mediaTelemetry.noopSink,
        AudioDeviceOutput,
        {runService = RunService, contentProvider = ContentProvider},
        {parent = Folder, masterVolume = a2}
    )
    local u34 = false

    return {
        provider = u33,
        dispose = function() -- Line: 90; upvalues: u34 (ref), u33 (val), AudioDeviceOutput (val), Folder (val)
            if u34 then
                return
            end

            u34 = true
            u33.dispose()
            AudioDeviceOutput:Destroy()

            if Folder ~= nil then
                Folder:Destroy()
            end
        end,
    }
end

return function(a1)
    -- Line: 115
    -- upvalues: useSignalState (val), GetMomentsCapabilities (val), React (val), Signals (val), UserInputService (val)
    -- upvalues: u26 (ref), ToMediaItem (val), FFlagProfileMomentSceneOutfitPoster (val), defaultCreateCoordinator (val)
    -- upvalues: Media (val)
    -- types: a1: table
    local activeIndex = a1.activeIndex
    local playbackActive = a1.playbackActive
    local u8 = useSignalState(GetMomentsCapabilities(false).getIsAutoPlayEnabled)
    local u13 = React.useMemo(
        function() -- Line: 122; upvalues: Signals (upval), activeIndex (val)
            local v1, v2 = Signals.createSignal(activeIndex)
            return {get = v1, set = v2}
        end,
        {}
    )
    local u18 = React.useMemo(
        function() -- Line: 127; upvalues: Signals (upval), playbackActive (val)
            local v1, v2 = Signals.createSignal(playbackActive)
            return {get = v1, set = v2}
        end,
        {}
    )
    local u23 = React.useMemo(
        function() -- Line: 132; upvalues: Signals (upval), u8 (val)
            local v1, v2 = Signals.createSignal(u8)
            return {get = v1, set = v2}
        end,
        {}
    )
    local u28 = React.useMemo(
        function() -- Line: 138; upvalues: Signals (upval)
            local v1, v2 = Signals.createSignal(true)
            return {get = v1, set = v2}
        end,
        {}
    )
    local v1 = {activeIndex, u13}

    React.useEffect(
        function() -- Line: 143; upvalues: u13 (val), activeIndex (val)
            u13.set(activeIndex)
        end,
        v1
    )

    v1 = {playbackActive, u18}
    React.useEffect(
        function() -- Line: 147; upvalues: u18 (val), playbackActive (val)
            u18.set(playbackActive)
        end,
        v1
    )

    v1 = {u8, u23}
    React.useEffect(
        function() -- Line: 150; upvalues: u23 (val), u8 (val)
            u23.set(u8)
        end,
        v1
    )

    v1 = {u28}
    React.useEffect(
        function() -- Line: 154; upvalues: UserInputService (upval), u26 (upval), u28 (val)
            if (UserInputService:GetDeviceType()) ~= Enum.DeviceType.Desktop and u26 ~= nil then
                local u11 = {}
                u11[1] = (u26.OnHide:Connect(function() -- Line: 158; upvalues: u28 (upval)
                    u28.set(false)
                end))
                u11[2] = u26.OnUnhide:Connect(function() -- Line: 161; upvalues: u28 (upval)
                    u28.set(true)
                end)

                return function() -- Line: 168; upvalues: u11 (val)
                    for i, j in u11 do
                        j:Disconnect()
                    end
                end
            end
        end,
        v1
    )

    local useMemo_5 = React.useMemo
    v1 = {a1.moments, a1.mediaCornerRadius}
    local u62 = useMemo_5(
        function() -- Line: 175; upvalues: a1 (val), ToMediaItem (upval), FFlagProfileMomentSceneOutfitPoster (upval)
            local v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1.moments, v3, v4 do
                v1 = ToMediaItem({kind = "moment", moment = j})

                if v1 ~= nil then
                    v1.cornerRadius = a1.mediaCornerRadius

                    if FFlagProfileMomentSceneOutfitPoster and j.metadata.isMomentScene == true then
                        v1.captureType = Enum.CaptureType.Screenshot
                        v1.posterContent = nil
                    end

                    table.insert(v2, v1)
                end
            end

            return v2
        end,
        v1
    )
    local v2 = {u18, u28}
    local u69 = React.useMemo(
        function() -- Line: 195; upvalues: u18 (val), u28 (val)
            return function(a1) -- Line: 196; upvalues: u18 (upval), u28 (upval)
                return u18.get(a1) and u28.get(a1)
            end
        end,
        v2
    )
    local v3 = {u62, u13, u69, u23}
    local u78 = React.useMemo(
        function() -- Line: 201; upvalues: u13 (val), u62 (val), u69 (val), u23 (val)
            return {
                getActiveIndex = u13.get,
                getItems = function(a1) -- Line: 204; upvalues: u62 (upval)
                    return u62
                end,
                getPlaybackActive = u69,
                getCanAutoPlay = u23.get,
            }
        end,
        v3
    )
    local createCoordinator = a1.createCoordinator

    if not createCoordinator then
        createCoordinator = defaultCreateCoordinator
    end

    local v4 = {u78, createCoordinator, 0}
    local u90 = React.useMemo(
        function() -- Line: 221; upvalues: createCoordinator (val), u78 (val)
            return createCoordinator(u78, 0)
        end,
        v4
    )
    local v5 = {u90}

    React.useEffect(
        function() -- Line: 225; upvalues: u90 (val)
            return function() -- Line: 226; upvalues: u90 (upval)
                u90.dispose()
            end
        end,
        v5
    )

    local v6 = {u90}
    React.useImperativeHandle(
        a1.handoffRef,
        function() -- Line: 230; upvalues: u90 (val)
            return {release = u90.dispose}
        end,
        v6
    )

    return React.createElement(
        Media.MediaPreloadProvider.Provider,
        {controllerProvider = u90.provider},
        a1.children
    )
end