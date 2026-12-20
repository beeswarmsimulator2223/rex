-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.ChromeWindow
-- Decompile time: 15.86 ms

local Songbird = script:FindFirstAncestor("Songbird")
local constants = require(Songbird.constants)
local Cryo = require(Songbird.Parent.Cryo)
local Foundation = require(Songbird.Parent.Foundation)
local React = require(Songbird.Parent.React)
local ReactUtils = require(Songbird.Parent.ReactUtils)
local Localization = require(Songbird.Parent.Localization)
local ChromeWindowFrame = require(Songbird.Components.ChromeWindowFrame)
local MarqueeScroller = require(Songbird.Components.MarqueeScroller)
local MusicIcon = require(Songbird.Components.MusicIcon)
local LikeButton = require(Songbird.Components.LikeButton)
local TrackingAudioIcon = require(Songbird.Components.TrackingAudioIcon)
local useLocalization = Localization.Hooks.useLocalization
local createNextOrder = ReactUtils.createNextOrder
local useCallback = React.useCallback
local useMemo = React.useMemo
local u54 = {isLoading = false}
u54.maxSize = Vector2.new(300, (1 / 0))

return function(a1)
    -- Line: 52
    -- upvalues: Cryo (val), u54 (val), createNextOrder (val), useMemo (val), useLocalization (val), useCallback (val)
    -- upvalues: React (val), Foundation (val), LikeButton (val), ChromeWindowFrame (val), constants (val)
    -- upvalues: TrackingAudioIcon (val), MusicIcon (val), MarqueeScroller (val)
    -- types: a1: table
    local v1
    local u6 = Cryo.Dictionary.join(u54, a1)
    local v2 = createNextOrder()
    local v3 = {u6.isLoading, u6.song}
    local v4 = useMemo(
        function() -- Line: 56; upvalues: u6 (val)
            if u6.isLoading or not u6.song then
                return "Loading"
            end

            if u6.song.meetsCriteria then
                return "MeetsCriteria"
            end

            return "Unverified"
        end,
        v3
    )
    local v5 = v4 ~= "MeetsCriteria"
    v3 = useLocalization({
        windowTitle = "CoreScripts.TopBar.Music",
        musicLoading = "CoreScripts.TopBar.MusicLoading",
        musicUnverified = "CoreScripts.TopBar.MusicNotVerified",
    })
    local v6 = {u6.onToggleLike}
    local v7 = useCallback(
        function() -- Line: 80; upvalues: u6 (val)
            if u6.onToggleLike then
                u6.onToggleLike()
            end
        end,
        v6
    )
    local v8 = {u6.song}
    local v9 = useMemo(
        function() -- Line: 86; upvalues: u6 (val)
            if u6.song then
                return table.concat(u6.song.artists, ", ")
            end

            return nil
        end,
        v8
    )
    v6 = if v5 then
        {}
    else
        {
            LikeButtonWrapper = React.createElement(
                Foundation.View,
                {tag = "auto-xy padding-right-xsmall"},
                {
                    LikeButton = React.createElement(
                        LikeButton,
                        {
                            isFavorited = if not u6.song then false else u6.song.isLiked,
                            onFavorite = v7,
                        }
                    ),
                }
            ),
        }
    local createElement_3 = React.createElement
    local v10 = {
        title = v3.windowTitle,
        maxSize = u6.maxSize,
        actions = v6,
        isFocused = u6.isFocused,
        onClose = u6.onClose,
        onUnfocus = u6.onUnfocus,
    }
    local v11 = {}
    local createElement_4 = React.createElement
    local View_2 = Foundation.View
    local v12 = {
        tag = "col auto-x align-y-center",
        Size = UDim2.new(1, 0, 0, constants.WINDOW_HEIGHT),
    }
    local v13 = {}

    if v4 == "MeetsCriteria" then
        v1 = nil
    else
        local createElement_5 = React.createElement
        local View_3 = Foundation.View
        local v14 = {
            Icon = React.createElement(
                TrackingAudioIcon,
                {isMoving = v4 == "Unverified"}
            ),
        }
        local createElement_7 = React.createElement
        local Text = Foundation.Text
        local v15 = {
            tag = "auto-xy text-body-medium content-emphasis shrink text-wrap text-align-x-left text-align-y-center",
        }
        local musicUnverified = if v4 ~= "Unverified" then v3.musicLoading else v3.musicUnverified
        v15.Text = musicUnverified
        v15.LayoutOrder = v2()
        v14.Alert = createElement_7(Text, v15)
        v1 = createElement_5(
            View_3,
            {tag = "auto-x size-0-full gap-medium row align-y-center"},
            v14
        )
    end

    v13.InvalidAudio = v1
    v1 = false

    if v4 == "MeetsCriteria" then
        v1 = React.createElement(
            Foundation.View,
            {tag = "auto-xy row gap-medium flex-between align-y-center"},
            {
                Icon = React.createElement(
                    MusicIcon,
                    {
                        layoutOrder = v2(),
                        thumbnailUrl = if not u6.song then nil else u6.song.thumbnailUrl,
                    }
                ),
                SongInfo = React.createElement(
                    Foundation.View,
                    {tag = "auto-xy col gap-xsmall shrink clip", LayoutOrder = v2()},
                    {
                        Title = React.createElement(
                            MarqueeScroller,
                            {speed = if not v5 then nil else 0, LayoutOrder = v2()},
                            {
                                Label = React.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "auto-xy shrink text-title-medium content-emphasis",
                                        Text = if not u6.song then "" else u6.song.title,
                                    }
                                ),
                            }
                        ),
                        Artists = React.createElement(
                            Foundation.Text,
                            {
                                tag = "auto-xy shrink text-body-small content-default",
                                Text = v9,
                                TextTruncate = Enum.TextTruncate.AtEnd,
                                LayoutOrder = v2(),
                            }
                        ),
                    }
                ),
            }
        )
    end

    v13.NowPlaying = v1
    v11.Body = createElement_4(View_2, v12, v13)

    return createElement_3(ChromeWindowFrame, v10, v11)
end