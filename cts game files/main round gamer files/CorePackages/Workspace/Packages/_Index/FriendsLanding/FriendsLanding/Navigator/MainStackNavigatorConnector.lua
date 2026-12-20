-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Navigator.MainStackNavigatorConnector
-- Decompile time: 2.31 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Roact = require(FriendsLanding.dependencies).Roact
local MainStackNavigator = require(FriendsLanding.Navigator.MainStackNavigator)
local FriendsLandingHeaderBar = require(FriendsLanding.Components.FriendsLandingHeaderBar)
local isFromConnectionsHub = require(FriendsLanding.Navigator.isFromConnectionsHub)
local Constants = require(FriendsLanding.Common.Constants)
local FFlagFixFriendsListGapInConnectionsHub = require(FriendsLanding.Flags.FFlagFixFriendsListGapInConnectionsHub)
local v1 = Roact.PureComponent:extend("MainStackNavigatorConnector")

function v1.render(a1)
    -- Line: 13
    -- upvalues: isFromConnectionsHub (val), Roact (val), MainStackNavigator (val), FriendsLandingHeaderBar (val)
    -- upvalues: FFlagFixFriendsListGapInConnectionsHub (val), Constants (val)
    local v1 = not isFromConnectionsHub(a1.props.navigation)
    local v2 = Roact.createElement(
        MainStackNavigator,
        {navigation = a1.props.navigation}
    )
    local createFragment = Roact.createFragment
    local v3 = {
        layout = Roact.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder}
        ),
    }
    v3.topBar = if not v1 then
        nil
    else
        Roact.createElement(
            FriendsLandingHeaderBar,
            {navigation = a1.props.navigation}
        )
    v3.navigator = if not FFlagFixFriendsListGapInConnectionsHub then
        v2
    else
        Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 1, if not v1 then 0 else -Constants.TOP_BAR_HEIGHT),
            },
            {MainStackNavigator = v2}
        )

    return createFragment(v3)
end

v1.router = MainStackNavigator.router

return v1