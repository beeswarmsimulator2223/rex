-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.PlayerListSwitcher
-- Decompile time: 4.25 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local UiModeStyleProvider = require(CorePackages.Workspace.Packages.Style).UiModeStyleProvider
local Parent = script.Parent
local Connection = Parent.Components.Connection
local PlayerListApp = require(Parent.Components.Presentation.PlayerListApp)
local PlayerListApp_2 = require(Parent.Components.PresentationMobile.PlayerListApp)
local Provider = (require(Connection.LayoutValues)).Provider
local CreateLayoutValues = require(Parent.CreateLayoutValues)
local SetPlayerListVisibility = require(Parent.Actions.SetPlayerListVisibility)
local PlayerListInitialVisibleState = require(Parent.PlayerListInitialVisibleState)
local FFlagPlayerListTwoTabsOnLegacy = PlayerList.Flags.FFlagPlayerListTwoTabsOnLegacy
local FFlagPlayerListKeepModalHiddenOnRemount = require(Parent.Flags.FFlagPlayerListKeepModalHiddenOnRemount)
local PlatformLeaderboardContainer = PlayerList.Container.PlatformLeaderboardContainer
local v1 = Roact.PureComponent:extend("PlayerListSwitcher")

function v1.didMount(a1)
    -- Line: 27
    -- upvalues: FFlagPlayerListKeepModalHiddenOnRemount (val), PlayerListInitialVisibleState (val)
    if FFlagPlayerListKeepModalHiddenOnRemount and a1.props.isSmallTouchDevice then
        a1.props.setPlayerListVisible(false)
        return
    end

    a1.props.setPlayerListVisible(PlayerListInitialVisibleState())
end

function v1:wrapWithUiModeStyleProvider(a2) -- Line: 35; upvalues: Roact (val), UiModeStyleProvider (val)
    return {
        ThemeProvider = Roact.createElement(
            UiModeStyleProvider,
            {
                style = {
                    themeName = self.props.appStyleForUiModeStyleProvider.themeName,
                    fontName = self.props.appStyleForUiModeStyleProvider.fontName,
                },
            },
            a2
        ),
    }
end

function v1.render(a1)
    -- Line: 46
    -- upvalues: Roact (val), Provider (val), CreateLayoutValues (val), PlayerListApp_2 (val), PlayerListApp (val)
    -- upvalues: FFlagPlayerListTwoTabsOnLegacy (val), PlatformLeaderboardContainer (val)
    local createElement = Roact.createElement
    local v1 = {layoutValues = CreateLayoutValues(false)}
    local v2 = {}
    local v3 = a1.props.isSmallTouchDevice
        and Roact.createElement(
            PlayerListApp_2,
            {setLayerCollectorEnabled = a1.props.setLayerCollectorEnabled}
        )
        or Roact.createElement(
            PlayerListApp,
            {setLayerCollectorEnabled = a1.props.setLayerCollectorEnabled}
        )
    v2.PlayerListApp = v3
    local v4 = createElement(Provider, v1, a1:wrapWithUiModeStyleProvider(v2))

    if FFlagPlayerListTwoTabsOnLegacy then
        return Roact.createElement(
            PlatformLeaderboardContainer,
            {},
            v4
        )
    end

    return v4
end

function v1.didUpdate(a1) -- Line: 66
    a1.props.setPlayerListVisible(not a1.props.isSmallTouchDevice)
end

return RoactRodux.connect(
    function(a1) -- Line: 70
        return {isSmallTouchDevice = a1.displayOptions.isSmallTouchDevice}
    end,
    function(a1) -- Line: 76; upvalues: SetPlayerListVisibility (val)
        return {
            setPlayerListVisible = function(a1_2) -- Line: 78; upvalues: a1 (val), SetPlayerListVisibility (upval)
                return a1(SetPlayerListVisibility(a1_2))
            end,
        }
    end
)(v1)