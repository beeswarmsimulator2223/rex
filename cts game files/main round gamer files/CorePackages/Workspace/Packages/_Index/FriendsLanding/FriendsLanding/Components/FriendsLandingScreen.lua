-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingScreen
-- Decompile time: 0.58 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Roact = require(FriendsLanding.dependencies).Roact
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local FriendsLandingContainer = require(FriendsLanding.Components.FriendsLandingContainer)
local v1 = Roact.PureComponent:extend("FriendsLandingScreen")
v1.defaultProps = {friends = {}}

function v1.render(a1) -- Line: 13; upvalues: FriendsLandingContext (val), Roact (val), FriendsLandingContainer (val)
    return FriendsLandingContext.with(function(a1)
        -- Line: 14
        -- upvalues: Roact (upval), FriendsLandingContainer (upval)
        return Roact.createElement(
            FriendsLandingContainer,
            {}
        )
    end)
end

return v1