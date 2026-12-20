-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiSongTile
-- Decompile time: 7.47 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local Cryo = require(Parent.Cryo)
local useSongAlbumArt = (require(Parent.Songbird)).useSongAlbumArt
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local executeAction = SduiCoreSystem.executeAction
local SduiTile = require(ServerDrivenUi.Content.SduiTile)
local SduiTileFooter = require(ServerDrivenUi.Content.SduiTileFooter)

return React.memo(function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), useSongAlbumArt (val), React (val), SduiActionType (val), executeAction (val)
    -- upvalues: SduiTileFooter (val), SduiTile (val), Cryo (val)
    local v1 = useTokens()
    local songId = a1.songId
    local v2 = useSongAlbumArt(songId)

    return React.createElement(
        SduiTile,
        Cryo.Dictionary.join(
            a1,
            {
                testId = "--sdui-song-tile",
                image = if not a1.image then
                    v2.value
                else
                    if a1.image == "" then v2.value else a1.image,
                onActivated = React.useCallback(
                    function()
                        -- Line: 35
                        -- upvalues: a1 (val), SduiActionType (upval), songId (val), executeAction (upval)
                        if a1.onActivated then
                            a1.onActivated()
                            return
                        end

                        local v1 = {
                            actionType = SduiActionType.OpenSongDetail,
                            actionParams = {songId = songId},
                        }
                        executeAction(v1, a1.analyticsContext, a1.sduiContext)
                    end,
                    {a1.onActivated, a1.sduiContext, a1.analyticsContext, songId}
                ),
                footerComponent = React.useMemo(
                    function() -- Line: 49; upvalues: a1 (val), React (upval), SduiTileFooter (upval)
                        if a1.footerComponent then
                            return a1.footerComponent
                        end

                        return React.createElement(
                            SduiTileFooter,
                            {testId = "--sdui-song-tile-footer-artist", leftText = a1.artistText}
                        )
                    end,
                    {a1.footerComponent, a1.artistText, v1}
                ),
            }
        )
    )
end)