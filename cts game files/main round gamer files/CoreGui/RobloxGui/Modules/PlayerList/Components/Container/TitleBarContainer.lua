-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Container.TitleBarContainer
-- Decompile time: 0.91 ms

local CorePackages = game:GetService("CorePackages")
local Parent_3 = script.Parent.Parent.Parent
local React = require(CorePackages.Packages.React)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)

require(CorePackages.Workspace.Packages.LeaderboardStore)

local useLeaderboardStore = PlayerList.Hooks.useLeaderboardStore
local TitleBarView = require(Parent_3.Components.PresentationCommon.TitleBarView)

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: useLeaderboardStore (val), React (val), TitleBarView (val)
    -- types: a1: table
    return React.createElement(
        TitleBarView,
        {
            gameStats = (useLeaderboardStore()).getGameStatsList(),
            size = a1.size,
            entrySizeX = a1.entrySizeX,
            layoutOrder = a1.layoutOrder,
            contentsVisible = a1.contentsVisible,
            isSmallTouchDevice = a1.isSmallTouchDevice,
            showDivider = a1.showDivider,
            showBackground = a1.showBackground,
            backgroundTransparency = a1.backgroundTransparency,
            useCustomTextColor = a1.useCustomTextColor,
            customTextColor = a1.customTextColor,
            headerPaddingLeft = a1.headerPaddingLeft,
        }
    )
end)