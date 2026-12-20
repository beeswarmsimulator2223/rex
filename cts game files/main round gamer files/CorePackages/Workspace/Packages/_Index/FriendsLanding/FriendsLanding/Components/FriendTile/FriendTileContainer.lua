-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendTile.FriendTileContainer
-- Decompile time: 2.98 ms

local Parent = script:FindFirstAncestor("FriendsLanding").Parent
local React = require(Parent.React)
local UserProfiles = require(Parent.UserProfiles)
local Dash = require(Parent.Dash)
local DataHydration = require(Parent.DataHydration)
local useSignalState = require(Parent.SignalsReact).useSignalState
local Signals = require(Parent.Signals)
local FriendTile = require(script.Parent.FriendTile)
local FFlagFriendsPageUserListEnabled = require(Parent.SharedFlags).FFlagFriendsPageUserListEnabled
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local useIsRobloxSubscriber = UserProfiles.Hooks.useIsRobloxSubscriber
local u43 = DataHydration.TrustedConnections.TrustedConnectionsStore.get()

return function(a1)
    -- Line: 19
    -- upvalues: FFlagFriendsPageUserListEnabled (val), UserProfiles (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: useIsRobloxSubscriber (val), React (val), Signals (val), u43 (val), useSignalState (val)
    -- upvalues: FriendTile (val), Dash (val)
    local v1 = if not FFlagFriendsPageUserListEnabled then
        UserProfiles.Hooks.useUserProfilesFetch({
            userIds = {a1.user.id},
            query = UserProfiles.Queries.userProfilesFriendsLandingQueryByUserIds,
        })
    else
        nil
    local v2 = nil

    if FFlagEnableBlackbirdCheck then
        v2 = useIsRobloxSubscriber(if not a1.user then nil else if not a1.user.id then nil else a1.user.id)
    end

    return React.createElement(
        FriendTile,
        Dash.join(
            a1,
            {
                userProfile = if not FFlagFriendsPageUserListEnabled then
                    if not v1.data then nil else v1.data.userProfiles[1]
                else
                    nil,
                trustedConnection = useSignalState(
                    (React.useMemo(
                        function() -- Line: 33; upvalues: Signals (upval), a1 (val), u43 (upval)
                            return Signals.createComputed(function(a1_2)
                                -- Line: 34
                                -- upvalues: a1 (upval), u43 (upval)
                                if a1.user and a1.user.id and a1.user.id ~= "" then
                                    return (u43.getIsTrustedConnection(a1.user.id).data(a1_2))
                                end

                                return nil
                            end)
                        end,
                        {if not a1.user then nil else a1.user.id}
                    ))
                ),
                isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else v2,
            }
        )
    )
end