-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Container.PlayerEntryContainer
-- Decompile time: 3.15 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent.Parent
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)

require(CorePackages.Workspace.Packages.LeaderboardStore)

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local PlayerIconInfoStore_2 = require(CorePackages.Workspace.Packages.PlayerIconInfoStore)
local useLeaderboardStore = PlayerList.Hooks.useLeaderboardStore
local PlayerEntryView = require(Parent.Components.PresentationCommon.PlayerEntryView)
local ClosePlayerDropDown = require(Parent.Actions.ClosePlayerDropDown)
local OpenPlayerDropDown = require(Parent.Actions.OpenPlayerDropDown)
local FFlagReplacePlayerIconRoduxWithSignal = SharedFlags.FFlagReplacePlayerIconRoduxWithSignal
local PlayerIconInfoStore = if not FFlagReplacePlayerIconRoduxWithSignal then
    nil
else
    PlayerIconInfoStore_2.PlayerIconInfoStore

return React.memo(
    RoactRodux.connect(
        function(a1) -- Line: 104
            return {
                selectedPlayer = a1.playerDropDown.selectedPlayer,
                dropdownOpen = a1.playerDropDown.isVisible,
                isSmallTouchDevice = a1.displayOptions.isSmallTouchDevice,
                isDirectionalPreferred = a1.displayOptions.isTenFootInterface,
            }
        end,
        function(a1) -- Line: 114; upvalues: ClosePlayerDropDown (val), OpenPlayerDropDown (val)
            return {
                closeDropdown = function() -- Line: 116; upvalues: a1 (val), ClosePlayerDropDown (upval)
                    return a1(ClosePlayerDropDown())
                end,
                openDropdown = function(a1_2) -- Line: 119; upvalues: a1 (val), OpenPlayerDropDown (upval)
                    return a1(OpenPlayerDropDown(a1_2))
                end,
            }
        end
    )(function(a1)
        -- Line: 65
        -- upvalues: useLeaderboardStore (val), FFlagReplacePlayerIconRoduxWithSignal (val), PlayerIconInfoStore (val)
        -- upvalues: SignalsReact (val), React (val), PlayerEntryView (val)
        -- types: a1: table
        local v1 = useLeaderboardStore()
        local playerIconInfo = if not FFlagReplacePlayerIconRoduxWithSignal then
            a1.playerIconInfo
        else
            SignalsReact.useSignalState((PlayerIconInfoStore.getPlayerIconInfoReactive(a1.player.UserId)))
        local v2 = v1.getGameStatsList()
        local v3 = v1.getPlayerEntry(a1.player, false)

        if v3 then
            return (React.createElement(
                PlayerEntryView,
                {
                    playerData = v3,
                    gameStats = v2,
                    size = a1.size,
                    entrySizeX = a1.entrySizeX,
                    layoutOrder = a1.layoutOrder,
                    player = a1.player,
                    titlePlayerEntry = a1.titlePlayerEntry,
                    playerIconInfo = playerIconInfo,
                    playerRelationship = a1.playerRelationship,
                    dropdownOpen = a1.dropdownOpen,
                    selectedPlayer = a1.selectedPlayer,
                    openDropdown = a1.openDropdown,
                    closeDropdown = a1.closeDropdown,
                    setDropDownPlayerDimensionY = a1.setDropDownPlayerDimensionY,
                    registerPlayerInstance = a1.registerPlayerInstance,
                    unregisterPlayerInstance = a1.unregisterPlayerInstance,
                    setSelectedPlayerId = a1.setSelectedPlayerId,
                    isSmallTouchDevice = a1.isSmallTouchDevice,
                    isDirectionalPreferred = a1.isDirectionalPreferred,
                }
            ))
        end

        return nil
    end)
)