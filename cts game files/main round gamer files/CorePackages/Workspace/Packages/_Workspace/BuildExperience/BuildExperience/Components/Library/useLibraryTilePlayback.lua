-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.useLibraryTilePlayback
-- Decompile time: 8.72 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local MediaPlayback = require(Parent.MediaPlayback)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local Signals = require(Parent.Signals)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(a1)
    -- Line: 35
    -- upvalues: Navigation (val), React (val), MediaPlayback (val), Signals (val), RoactNavigation (val)
    -- upvalues: sendBuildExperienceEvent (val)
    -- types: a1: table
    local u3 = Navigation.useNavigation()
    local u7, u8 = React.useState(nil)
    local u12, u13 = React.useState(false)
    local v1, u18 = React.useState(nil)
    local u22 = React.useRef(nil)
    local u27 = if v1 == nil then
        nil
    else
        if v1.soundId ~= u7 then nil else if v1.store ~= u22.current then nil else v1
    local v2 = {u7}

    React.useEffect(
        function()
            -- Line: 48
            -- upvalues: u7 (val), MediaPlayback (upval), u22 (val), Signals (upval), u18 (val), u13 (val), u8 (val)
            if u7 == nil then
                return nil
            end

            local u2 = u7
            local u6 = MediaPlayback.getAudioPlaybackStore(false)
            local u10 = u6.getOrCreateAudioStore(u2, false)
            u22.current = u10
            local u15 = Signals.createEffect(function(a1) -- Line: 56; upvalues: u18 (upval), u2 (val), u10 (val)
                u18({
                    soundId = u2,
                    store = u10,
                    isLoaded = u10.getIsLoaded(a1),
                    isPlaying = u10.getIsPlaying(a1),
                })
            end)
            local u19 = task.delay(
                15,
                function() -- Line: 64; upvalues: u10 (val), u13 (upval), u8 (upval)
                    if not u10.getIsLoaded(false) then
                        u13(false)
                        u8(nil)
                    end
                end
            )

            return function() -- Line: 70; upvalues: u22 (upval), u19 (val), u15 (val), u10 (val), u6 (val), u2 (val)
                u22.current = nil
                task.cancel(u19)
                u15()
                u10.stop()
                u6.destroyAudioStore(u2, false)
            end
        end,
        v2
    )

    v2 = {u12, u27}
    React.useEffect(
        function() -- Line: 79; upvalues: u12 (val), u27 (val), u13 (val), MediaPlayback (upval)
            if u12 and u27 ~= nil and u27.isLoaded then
                u13(false)
                MediaPlayback.getAudioPlaybackStore(false).pauseAll()
                u27.store.play()
            end
        end,
        v2
    )

    local isOpen = true

    if u7 ~= nil then
        isOpen = a1.isOpen

        if isOpen then
            isOpen = table.find(a1.visibleSoundIds, u7) ~= nil
        end
    end

    local v3 = {isOpen}
    React.useEffect(
        function() -- Line: 89; upvalues: isOpen (val), u13 (val), u8 (val)
            if not isOpen then
                u13(false)
                u8(nil)
            end
        end,
        v3
    )

    v3 = {u3 or false}
    React.useEffect(
        function() -- Line: 96; upvalues: u3 (val), RoactNavigation (upval), u13 (val), u8 (val)
            if u3 == nil then
                return nil
            end

            local u8_2 = u3.addListener(
                RoactNavigation.Events.WillBlur,
                function() -- Line: 100; upvalues: u13 (upval), u8 (upval)
                    u13(false)
                    u8(nil)
                end
            )

            return function() -- Line: 104; upvalues: u8_2 (val)
                u8_2.remove()
            end
        end,
        v3
    )

    local isPlaying = false

    if u27 ~= nil then
        isPlaying = u27.isPlaying
    end

    local surface = a1.surface
    local v4 = {u7, u27, isPlaying, u12, surface}
    v3 = React.useCallback(
        function(a1)
            -- Line: 111
            -- upvalues: u7 (val), isPlaying (val), u12 (val), u13 (val), u27 (val), u8 (val)
            -- upvalues: sendBuildExperienceEvent (upval), surface (val)
            -- types: a1: string
            local v1 = a1 == u7 and (isPlaying or u12)

            if not v1 then
                u8(a1)
                u13(true)
            else
                u13(false)

                if u27 ~= nil then
                    u27.store.pause()
                end
            end

            sendBuildExperienceEvent(
                "LIBRARY_ASSET_CLICK",
                {universeId = game.GameId, placeId = game.PlaceId},
                {
                    kind = "Sound",
                    surface = surface,
                    action = if not v1 then "tile_play" else "tile_pause",
                }
            )
        end,
        v4
    )

    return {
        playingSoundId = if isPlaying then u7 else if not u12 then nil else u7,
        onTogglePlayback = v3,
    }
end