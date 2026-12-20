-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MusicPicker.MusicPicker.Hooks.useMusicPickerAnalytics
-- Decompile time: 4.53 ms

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local Parent = MusicPicker.Parent
local React = require(Parent.React)
local Songbird = require(Parent.Songbird)
local sendAudioPlayerAnalytics = Songbird.Analytics.sendAudioPlayerAnalytics
local AnalyticActions = Songbird.Analytics.AnalyticActions

require(MusicPicker.Types.MusicPickerTypes)

local function thumbnailIdFor(a1, a2) -- Line: 51; types: a1: table, a2: number
    local v1 = a1[a2]

    if v1 ~= nil then
        return (tostring(v1.thumbnailAssetId))
    end

    return "-1"
end

return function(a1)
    -- Line: 56
    -- upvalues: React (val), sendAudioPlayerAnalytics (val), AnalyticActions (val)
    -- types: a1: table
    local source = a1.source
    local previewingId = a1.previewingId
    local savedIds = a1.savedIds
    local itemsById = a1.itemsById
    local u8 = React.useRef(nil)
    local v1 = {previewingId, source, itemsById}

    React.useEffect(
        function()
            -- Line: 66
            -- upvalues: u8 (val), previewingId (val), sendAudioPlayerAnalytics (upval), AnalyticActions (upval)
            -- upvalues: source (val), itemsById (val)
            local v1
            local current = u8.current

            if (if current == nil then nil else current.songId)
                == (if previewingId == nil then nil else tostring(previewingId)) then
                return
            end

            if current ~= nil then
                sendAudioPlayerAnalytics({
                    action = AnalyticActions.AudioStopped,
                    songId = current.songId,
                    thumbnailId = current.thumbnailId,
                    source = source,
                })
            end

            if previewingId == nil then
                u8.current = nil
                return
            end

            local v2 = itemsById[previewingId]
            local v3 = if v2 == nil then "-1" else tostring(v2.thumbnailAssetId)

            sendAudioPlayerAnalytics({
                action = AnalyticActions.AudioPlay,
                songId = v1,
                thumbnailId = v3,
                source = source,
            })

            u8.current = {songId = v1, thumbnailId = v3}
        end,
        v1
    )

    local u20 = React.useRef(source)
    u20.current = source

    React.useEffect(
        function()
            -- Line: 103
            -- upvalues: u8 (val), sendAudioPlayerAnalytics (upval), AnalyticActions (upval), u20 (val)
            return function()
                -- Line: 104
                -- upvalues: u8 (upval), sendAudioPlayerAnalytics (upval), AnalyticActions (upval), u20 (upval)
                local current = u8.current

                if current ~= nil then
                    sendAudioPlayerAnalytics({
                        action = AnalyticActions.AudioStopped,
                        songId = current.songId,
                        thumbnailId = current.thumbnailId,
                        source = u20.current,
                    })

                    u8.current = nil
                end
            end
        end,
        {}
    )

    local u29 = React.useRef(nil)
    local v2 = {savedIds, source, itemsById}

    React.useEffect(
        function()
            -- Line: 121
            -- upvalues: u29 (val), savedIds (val), sendAudioPlayerAnalytics (upval), AnalyticActions (upval)
            -- upvalues: itemsById (val), source (val)
            local v1, v2, v3
            local current = u29.current
            u29.current = savedIds

            if current == nil then
                return
            end

            local v4 = nil
            local v5 = nil

            for i, j in savedIds, v4, v5 do
                if j and not current[i] then
                    v2 = sendAudioPlayerAnalytics
                    v3 = {action = AnalyticActions.Like, songId = tostring(i)}
                    v1 = itemsById[i]
                    v3.thumbnailId = if v1 == nil then "-1" else tostring(v1.thumbnailAssetId)
                    v3.source = source

                    v2(v3)
                end
            end

            v4 = nil
            v5 = nil

            for k, n in current, v4, v5 do
                if n and not savedIds[k] then
                    v2 = sendAudioPlayerAnalytics
                    v3 = {action = AnalyticActions.Unlike, songId = tostring(k)}
                    v1 = itemsById[k]
                    v3.thumbnailId = if v1 == nil then "-1" else tostring(v1.thumbnailAssetId)
                    v3.source = source

                    v2(v3)
                end
            end
        end,
        v2
    )

    return React.useCallback(
        function(a1)
            -- Line: 154
            -- upvalues: sendAudioPlayerAnalytics (upval), AnalyticActions (upval), itemsById (val), source (val)
            -- types: a1: number
            local v1 = sendAudioPlayerAnalytics
            local v2 = {action = AnalyticActions.AudioPause, songId = tostring(a1)}
            local v3 = itemsById[a1]
            v2.thumbnailId = if v3 == nil then "-1" else tostring(v3.thumbnailAssetId)
            v2.source = source

            v1(v2)
        end,
        {source, itemsById}
    )
end