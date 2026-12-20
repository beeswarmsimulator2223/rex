-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Media.MomentMediaCoordinatorProvider
-- Decompile time: 12.27 ms

local v1
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local ContentProvider = game:GetService("ContentProvider")
local UserInputService = game:GetService("UserInputService")
local u31 = nil

pcall(function() -- Line: 30; upvalues: u31 (ref)
    u31 = game:GetService("AppLifecycleObserverService")
end)

local React = require(Parent.React)
local Signals = require(Parent.Signals)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local enableAudioPlaybackInApp = require(Parent.MediaPlayback).enableAudioPlaybackInApp
local MomentsCommon = require(Parent.MomentsCommon)
local Media = MomentsCommon.Media
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities

require(Moments.Components.Feed.FeedTypes)

local createFeedMediaSource = require(script.Parent.createFeedMediaSource)
local getFeedMuteVariant = require(Moments.Components.FeedMuteToggle.getFeedMuteVariant)
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)

local function shouldPauseWhenAppHidden() -- Line: 92; upvalues: UserInputService (val)
    return UserInputService:GetDeviceType() ~= Enum.DeviceType.Desktop
end

local function defaultCreateCoordinator(a1)
    -- Line: 97
    -- upvalues: enableAudioPlaybackInApp (val), CoreGui (val), HttpService (val), RunService (val)
    -- upvalues: ContentProvider (val), Media (val), getFeedMuteVariant (val), GetMomentsPreferencesStore (val)
    enableAudioPlaybackInApp()

    local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
    AudioDeviceOutput.Name = "MomentMediaAudioOutput"
    AudioDeviceOutput.Parent = CoreGui
    local Folder = Instance.new("Folder")
    Folder.Name = "MomentMediaRoot_" .. HttpService:GenerateGUID(false)
    Folder.Parent = CoreGui
    local u49 = Media.createMediaPreloadCoordinator(
        a1,
        Media.selectPreloadPolicy(),
        Media.mediaTelemetry.noopSink,
        AudioDeviceOutput,
        {runService = RunService, contentProvider = ContentProvider},
        {
            parent = Folder,
            getUserMuted = if getFeedMuteVariant() == nil then
                nil
            else
                GetMomentsPreferencesStore(false).getFeedGlobalMute,
        }
    )

    return {
        provider = u49,
        dispose = function() -- Line: 140; upvalues: u49 (val), AudioDeviceOutput (val), Folder (val)
            u49.dispose()
            AudioDeviceOutput:Destroy()
            Folder:Destroy()
        end,
    }
end

return function(a1)
    -- Line: 148
    -- upvalues: useSignalState (val), GetMomentsCapabilities (val), defaultCreateCoordinator (val), React (val)
    -- upvalues: Signals (val), UserInputService (val), u31 (ref), createFeedMediaSource (val), Media (val)
    -- types: a1: table
    local pager = a1.pager
    local u7 = useSignalState(GetMomentsCapabilities(false).getIsAutoPlayEnabled)
    local playbackActive = a1.playbackActive
    local createCoordinator = a1.createCoordinator

    if not createCoordinator then
        createCoordinator = defaultCreateCoordinator
    end

    local u16 = React.useMemo(
        function() -- Line: 168; upvalues: Signals (upval), playbackActive (val)
            local v1, v2 = Signals.createSignal(playbackActive)
            return {get = v1, set = v2}
        end,
        {}
    )
    local u22 = React.useMemo(
        function() -- Line: 173; upvalues: Signals (upval), u7 (val)
            local v1, v2 = Signals.createSignal(u7)
            return {get = v1, set = v2}
        end,
        {}
    )
    local u27 = React.useMemo(
        function() -- Line: 177; upvalues: Signals (upval)
            local v1, v2 = Signals.createSignal(true)
            return {get = v1, set = v2}
        end,
        {}
    )
    local v1 = {playbackActive, u16}

    React.useEffect(
        function() -- Line: 182; upvalues: u16 (val), playbackActive (val)
            u16.set(playbackActive)
        end,
        v1
    )

    v1 = {u7, u22}
    React.useEffect(
        function() -- Line: 185; upvalues: u22 (val), u7 (val)
            u22.set(u7)
        end,
        v1
    )

    v1 = {u27}
    React.useEffect(
        function() -- Line: 192; upvalues: UserInputService (upval), u27 (val), u31 (upval)
            if not ((UserInputService:GetDeviceType()) ~= Enum.DeviceType.Desktop) then
                return
            end

            local u10 = {}

            if u31 ~= nil then
                table.insert(
                    u10,
                    (u31.OnHide:Connect(function() -- Line: 196; upvalues: u27 (upval)
                        u27.set(false)
                    end))
                )

                table.insert(
                    u10,
                    (u31.OnUnhide:Connect(function() -- Line: 199; upvalues: u27 (upval)
                        u27.set(true)
                    end))
                )
            end

            return function() -- Line: 207; upvalues: u10 (val)
                for i, j in u10 do
                    j:Disconnect()
                end
            end
        end,
        v1
    )

    v1 = {u16, u27}
    local u54 = React.useMemo(
        function() -- Line: 218; upvalues: u16 (val), u27 (val)
            return function(a1) -- Line: 219; upvalues: u16 (upval), u27 (upval)
                return u16.get(a1) and u27.get(a1)
            end
        end,
        v1
    )
    local v2 = {pager, createCoordinator, u54, u22}
    local u65 = React.useMemo(
        function()
            -- Line: 227
            -- upvalues: createFeedMediaSource (upval), pager (val), u54 (val), u22 (val), createCoordinator (val)
            return createCoordinator((createFeedMediaSource(pager, u54, u22.get)))
        end,
        v2
    )
    local v3 = {u65}

    React.useEffect(
        function() -- Line: 239; upvalues: u65 (val)
            return function() -- Line: 240; upvalues: u65 (upval)
                u65.dispose()
            end
        end,
        v3
    )

    local useEffect_5 = React.useEffect
    v3 = {u65, a1.onMediaItemLoadAttempted, a1.onMediaItemFailed}

    useEffect_5(
        function() -- Line: 245; upvalues: a1 (val), Signals (upval), u65 (val)
            local onMediaItemLoadAttempted = a1.onMediaItemLoadAttempted
            local onMediaItemFailed = a1.onMediaItemFailed

            if onMediaItemLoadAttempted == nil and onMediaItemFailed == nil then
                return
            end

            local u4 = {}
            local u5 = {}
            local u6 = false
            local u12 = Signals.createEffect(function(a1)
                -- Line: 255
                -- upvalues: u65 (upval), onMediaItemLoadAttempted (val), u4 (val), u6 (ref), onMediaItemFailed (val)
                -- upvalues: u5 (val)
                local v1
                local v2 = u65.provider.getControllerMap(a1)
                local v3 = nil
                local v4 = nil

                for i, j in v2, v3, v4 do
                    if onMediaItemLoadAttempted ~= nil and not u4[i] then
                        u4[i] = true
                        task.defer(function()
                            -- Line: 261
                            -- upvalues: u6 (upval), onMediaItemLoadAttempted (upval), i (val)
                            if not u6 then
                                onMediaItemLoadAttempted(i)
                            end
                        end)
                    end

                    v1 = if onMediaItemFailed == nil then nil else j.getState(v5)

                    if v1 ~= nil and v1.readiness == "Failed" and not u5[i] then
                        u5[i] = true
                        local failureReason = v1.failureReason

                        task.defer(function()
                            -- Line: 272
                            -- upvalues: u6 (upval), onMediaItemFailed (upval), i (val), failureReason (val)
                            if not u6 then
                                onMediaItemFailed(i, failureReason)
                            end
                        end)
                    end
                end
            end)

            return function() -- Line: 281; upvalues: u6 (ref), u12 (val)
                u6 = true
                u12()
            end
        end,
        v3
    )

    return React.createElement(
        Media.MediaPreloadProvider.Provider,
        {controllerProvider = u65.provider},
        a1.children
    )
end