-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.ChromeWindowWrapper
-- Decompile time: 5.11 ms

local Songbird = script:FindFirstAncestor("Songbird")
local React = require(Songbird.Parent.React)
local ChromeWindow = require(Songbird.Components.ChromeWindow)
local useCurrentSong = require(Songbird.Hooks.useCurrentSong)
local getFFlagSongbirdMusicIconThumbnail = require(Songbird.Flags.getFFlagSongbirdMusicIconThumbnail)
local useSongAlbumArt = require(Songbird.Hooks.useSongAlbumArt)
local useCallback = React.useCallback
local useMemo = React.useMemo

return function(a1)
    -- Line: 21
    -- upvalues: useCurrentSong (val), useMemo (val), getFFlagSongbirdMusicIconThumbnail (val), useSongAlbumArt (val)
    -- upvalues: useCallback (val), React (val), ChromeWindow (val)
    -- types: a1: table
    local v1
    local u2 = useCurrentSong()
    local v2 = {u2}
    local v3 = useMemo(
        function() -- Line: 24; upvalues: u2 (val)
            if u2 then
                return (tonumber(u2.metadata.AssetId))
            end

            return nil
        end,
        v2
    )
    local meetsCriteria = getFFlagSongbirdMusicIconThumbnail() and u2 and u2.meetsCriteria
    v2 = useSongAlbumArt(if not meetsCriteria then nil else v3)
    local value = if not meetsCriteria then nil else v2.value
    local v4 = {u2}
    local v5 = useCallback(
        function() -- Line: 32; upvalues: u2 (val)
            if u2 then
                u2.toggleFavorite()
            end
        end,
        v4
    )
    local createElement = React.createElement
    local v6 = {}

    if not u2 then
        v1 = nil
    else
        v1 = {title = u2.metadata.Title}
        v1.artists = {u2.metadata.Artist}
        v1.isLiked = u2.isFavorited
        v1.meetsCriteria = u2.meetsCriteria
        v1.thumbnailUrl = value
    end

    v6.song = v1
    v6.isFocused = a1.isFocused
    v6.maxSize = a1.maxSize
    v6.onToggleLike = v5
    v6.onClose = a1.onClose
    v6.onUnfocus = a1.onUnfocus

    return createElement(ChromeWindow, v6)
end