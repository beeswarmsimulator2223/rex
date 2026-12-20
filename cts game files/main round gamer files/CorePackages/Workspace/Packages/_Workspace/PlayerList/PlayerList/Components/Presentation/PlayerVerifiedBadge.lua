-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.PlayerVerifiedBadge
-- Decompile time: 1.66 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local useVerifiedBadge = require(Parent.UserProfiles).Hooks.useVerifiedBadge
local VerifiedBadge = require(Parent.VerifiedBadges.VerifiedBadge)
local FFlagEnableVerifiedBadgeStore = require(Parent.SharedFlags).FFlagEnableVerifiedBadgeStore

return React.memo(function(a1)
    -- Line: 13
    -- upvalues: FFlagEnableVerifiedBadgeStore (val), useVerifiedBadge (val), React (val), VerifiedBadge (val)
    -- types: a1: table
    local HasVerifiedBadge = if not FFlagEnableVerifiedBadgeStore then
        a1.player.HasVerifiedBadge
    else
        useVerifiedBadge(a1.player)

    if not HasVerifiedBadge then
        return nil
    end

    return React.createElement(
        VerifiedBadge,
        {LayoutOrder = a1.layoutOrder}
    )
end)