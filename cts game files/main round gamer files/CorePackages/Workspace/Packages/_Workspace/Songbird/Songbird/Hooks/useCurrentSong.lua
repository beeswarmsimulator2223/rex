-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Hooks.useCurrentSong
-- Decompile time: 8.87 ms

local Songbird = script:FindFirstAncestor("Songbird")
local AssetFavorites = require(Songbird.Parent.AssetFavorites)
local Cryo = require(Songbird.Parent.Cryo)
local React = require(Songbird.Parent.React)
local ReactSceneUnderstanding = require(Songbird.Parent.ReactSceneUnderstanding)
local useAudioMetadata = require(Songbird.Hooks.useAudioMetadata)
local getAssetIdForAudioSource = require(Songbird.Common.getAssetIdForAudioSource)

require(Songbird.types)

local logger = require(Songbird.logger)
local AnalyticActions = require(Songbird.Analytics.AnalyticActions)
local sendChromeWindowAnalytics = require(Songbird.Analytics.sendChromeWindowAnalytics)
local useMemo = React.useMemo
local useAudibleSounds = ReactSceneUnderstanding.useAudibleSounds
local useAssetFavoriting = AssetFavorites.useAssetFavoriting

return function()
    -- Line: 21
    -- upvalues: useAudibleSounds (val), useMemo (val), Cryo (val), getAssetIdForAudioSource (val)
    -- upvalues: useAudioMetadata (val), useAssetFavoriting (val), logger (val), sendChromeWindowAnalytics (val)
    -- upvalues: AnalyticActions (val)
    local u1 = useAudibleSounds()
    local v1 = {u1}
    local u6 = useMemo(
        function() -- Line: 30; upvalues: Cryo (upval), u1 (val), getAssetIdForAudioSource (upval)
            return Cryo.List.filter(
                u1,
                function(a1) -- Line: 31; upvalues: getAssetIdForAudioSource (upval); types: a1: userdata
                    return getAssetIdForAudioSource(a1) ~= nil
                end
            )
        end,
        v1
    )
    local v2 = {u6}
    local v3 = useMemo(
        function() -- Line: 36; upvalues: Cryo (upval), u6 (val), getAssetIdForAudioSource (upval)
            return Cryo.List.map(
                u6,
                function(a1) -- Line: 37; upvalues: getAssetIdForAudioSource (upval); types: a1: userdata
                    return getAssetIdForAudioSource(a1)
                end
            )
        end,
        v2
    )
    local u14 = useAudioMetadata(v3)
    local u17 = useAssetFavoriting(v3)

    return (useMemo(
        function()
            -- Line: 47
            -- upvalues: logger (upval), u6 (val), getAssetIdForAudioSource (upval), u14 (val), u17 (val)
            -- upvalues: sendChromeWindowAnalytics (upval), AnalyticActions (upval)
            local FullName, v1, v2, v3
            logger:info((("determining currently playing song from %* audio sources..."):format(#u6)))

            for i, j in u6 do
                local u122 = getAssetIdForAudioSource(j)

                if u122 then
                    v1 = u14.getByAssetId(u122)
                    v2 = true
                    v3 = logger
                    FullName = j:GetFullName()

                    v3:info((("processing audio source: %* (AssetId: %*, Path: %*)"):format(j, u122, FullName)))

                    if not v1 then
                        logger:warning("no metadata found. skipping...")
                    elseif not v1.AudioType then
                        logger:debug((("%* has no AudioSubType classification. skipping..."):format(v1.Title)))
                    else
                        if v1.AudioType == Enum.AudioSubType.Music then
                            logger:debug((("%* is classified as music. checking if it meets criteria..."):format(v1.Title)))

                            if not v1.RecordingCode or v1.RecordingCode == "" then
                                logger:debug((("%* does not meet criteria (no recording code found)"):format(v1.Title)))

                                v2 = false
                            end

                            if v2 then
                                logger:info((("%* meets criteria"):format(v1.Title)))
                            end

                            return {
                                sound = j,
                                metadata = v1,
                                meetsCriteria = v2,
                                isFavorited = u17.getByAssetId(u122),
                                toggleFavorite = function()
                                    -- Line: 93
                                    -- upvalues: u17 (upval), u122 (val), sendChromeWindowAnalytics (upval)
                                    -- upvalues: AnalyticActions (upval), logger (upval)
                                    local v1 = u122
                                    return ((u17.toggleFavorite(v1)):andThen(function(a1)
                                        -- Line: 96
                                        -- upvalues: sendChromeWindowAnalytics (upval), u122 (upval)
                                        -- upvalues: AnalyticActions (upval)
                                        if a1 then
                                            sendChromeWindowAnalytics({assetId = u122, action = AnalyticActions.Like})
                                            return
                                        end

                                        sendChromeWindowAnalytics({assetId = u122, action = AnalyticActions.Unlike})
                                    end)):catch(function(a1) -- Line: 103; upvalues: logger (upval)
                                        logger:warning(a1)
                                    end)
                                end,
                            }
                        end

                        logger:debug((("%* is not classified as music. instead classified as: %*. skipping..."):format(v1.Title, v1.AudioType.Name)))
                    end
                end
            end

            return nil
        end,
        {u14.getByAssetId, u6, u17.getByAssetId, u17.toggleFavorite}
    ))
end