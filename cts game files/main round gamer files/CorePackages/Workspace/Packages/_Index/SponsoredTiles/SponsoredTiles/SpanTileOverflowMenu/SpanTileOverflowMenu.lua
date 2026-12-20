-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTiles.SponsoredTiles.SpanTileOverflowMenu.SpanTileOverflowMenu
-- Decompile time: 9.44 ms

local Parent = script:FindFirstAncestor("SponsoredTiles").Parent
local React = require(Parent.React)
local useOverflowMenuOpen = (require(Parent.AppBlox)).useOverflowMenuOpen
local gameTileOverflowMenuAction = require(Parent.DiscoveryAnalytics).Events.gameTileOverflowMenuAction
local GameTile = require(Parent.GameTile)
local GameTileContextualActions = GameTile.GameTileContextualActions
local GameTileOverflowMenu = GameTile.GameTileOverflowMenu
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppGameTileNotInterestedDirectAction = SharedFlags.FFlagLuaAppGameTileNotInterestedDirectAction
local FFlagLuaAppEnableNxMRoduxApportioning = SharedFlags.FFlagLuaAppEnableNxMRoduxApportioning

return function(a1)
    -- Line: 38
    -- upvalues: useOverflowMenuOpen (val), React (val), FFlagLuaAppEnableNxMRoduxApportioning (val)
    -- upvalues: gameTileOverflowMenuAction (val), FFlagLuaAppGameTileNotInterestedDirectAction (val)
    -- upvalues: GameTileContextualActions (val), GameTileOverflowMenu (val)
    -- types: a1: table
    local hoverKey = a1.hoverKey
    local u4 = useOverflowMenuOpen(hoverKey)
    local useMemo = React.useMemo
    local v1 = {a1.availableMenuItems}
    local u10 = useMemo(
        function() -- Line: 42; upvalues: a1 (val)
            local v1 = {}

            for i, j in a1.availableMenuItems do
                table.insert(v1, i)
            end

            return table.concat(v1, ",")
        end,
        v1
    )
    local useCallback = React.useCallback
    local v2 = {
        a1.universeId,
        a1.appPage,
        a1.topicId,
        if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType,
    }
    local u28 = useCallback(
        function(a1_2, a2)
            -- Line: 51
            -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), a1 (val), gameTileOverflowMenuAction (upval)
            -- types: a1_2: boolean, a2: string?
            local v1 = {}
            local universeId_2 = if not FFlagLuaAppEnableNxMRoduxApportioning then
                a1.universeId
            else
                tostring(a1.universeId or "")
            v1.universeId = universeId_2
            v1.sortId = a1.topicId
            v1.actionType = if not a1_2 then "GameTileOverflowMenuOpened" else "GameTileOverflowMenuClosed"
            v1.availableMenuItems = a2
            v1.contentType = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType

            gameTileOverflowMenuAction(v1, a1.appPage or "Unknown")
        end,
        v2
    )
    local u32 = React.useRef(false)
    local v3 = {u28}
    v2 = React.useCallback(
        function(a1, a2) -- Line: 76; upvalues: u32 (val), u28 (val); types: a1: boolean, a2: string?
            u32.current = true
            u28(a1, a2)
        end,
        v3
    )
    local u43 = React.useRef(u4)
    local v4 = {u4, u10, u28}

    React.useEffect(
        function() -- Line: 84; upvalues: u4 (val), u43 (val), u32 (val), u28 (val), u10 (val)
            if u4 ~= u43.current then
                u43.current = u4

                if u4 and not u32.current then
                    u28(false, u10)
                end

                u32.current = false
            end
        end,
        v4
    )

    if not (if a1.isHovered then
        next(a1.availableMenuItems) ~= nil
    else
        if a1.isSelected then
            next(a1.availableMenuItems) ~= nil
        else
            u4 and next(a1.availableMenuItems) ~= nil) then
        return nil
    end

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = a1.zIndex},
        {
            OverflowMenu = React.createElement(
                if not FFlagLuaAppGameTileNotInterestedDirectAction then GameTileOverflowMenu else GameTileContextualActions,
                {
                    isHovered = a1.isHovered,
                    isSelected = a1.isSelected,
                    universeId = tostring(a1.universeId or ""),
                    placeId = a1.placeId,
                    collectionId = a1.topicId,
                    appPage = a1.appPage,
                    setGameHidden = a1.setGameHidden,
                    menuKey = hoverKey,
                    menuOpen = u4,
                    onMenuOpenChanged = v2,
                    parentRef = a1.parentRef,
                    isSponsored = a1.isSponsored,
                    payerName = a1.payerName,
                    sponsoredUserCohort = a1.sponsoredUserCohort,
                    adId = a1.adId,
                    availableMenuItems = a1.availableMenuItems,
                    contentType = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType,
                }
            ),
        }
    )
end