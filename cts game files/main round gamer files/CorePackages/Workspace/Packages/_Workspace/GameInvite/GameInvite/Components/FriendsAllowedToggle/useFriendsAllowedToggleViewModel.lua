-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.FriendsAllowedToggle.useFriendsAllowedToggleViewModel
-- Decompile time: 5.18 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local u23 = (require(Parent.Loggers)).Logger:new(script.Name)

require(GameInvite.Stores.createVipServerFriendsAllowedStore)

local getVipServerFriendsAllowedStore = require(GameInvite.Stores.getVipServerFriendsAllowedStore)
local DataStatus = DataHydration.DataStatus

return function(a1)
    -- Line: 32
    -- upvalues: getVipServerFriendsAllowedStore (val), React (val), SignalsReact (val), u23 (val), DataStatus (val)
    -- types: a1: table
    local u3 = getVipServerFriendsAllowedStore(false)
    local vipServerId = a1.vipServerId
    local v1 = {u3, vipServerId}
    local v2 = React.useMemo(
        function() -- Line: 36; upvalues: u3 (val), vipServerId (val)
            return u3.getAndFetchFriendsAllowed(vipServerId)
        end,
        v1
    )
    local v3 = SignalsReact.useSignalState(v2.data)
    v1 = SignalsReact.useSignalState(v2.status)
    local v4, u24 = React.useState(false)
    local v5, u29 = React.useState(false)
    local u33 = React.useRef(true)

    React.useEffect(
        function() -- Line: 46; upvalues: u33 (val)
            return function() -- Line: 47; upvalues: u33 (upval)
                u33.current = false
            end
        end,
        {}
    )

    local v6 = {u3, vipServerId}
    local v7 = React.useCallback(
        function(a1)
            -- Line: 52
            -- upvalues: u24 (val), u29 (val), u3 (val), vipServerId (val), u23 (upval), u33 (val)
            -- types: a1: boolean
            u24(true)
            u29(false)

            ;((u3.setFriendsAllowed(vipServerId, a1)):catch(function(a1)
                -- Line: 57
                -- upvalues: u23 (upval), u33 (upval), u29 (upval)
                u23:warning((("Failed to update friendsAllowed: %*"):format(a1.errorMessage or a1)))

                if u33.current then
                    u29(true)
                end
            end)):finally(function() -- Line: 63; upvalues: u33 (upval), u24 (upval)
                if u33.current then
                    u24(false)
                end
            end)
        end,
        v6
    )
    local u49 = v1 == DataStatus.Failed
    local onHeightChanged = a1.onHeightChanged
    local v8 = {u49, onHeightChanged}

    React.useEffect(
        function() -- Line: 72; upvalues: u49 (val), onHeightChanged (val)
            if u49 then
                onHeightChanged(0)
            end
        end,
        v8
    )

    if u49 then
        return nil
    end

    local v9 = {layoutOrder = a1.layoutOrder}
    local friendsAllowed = false

    if v3 ~= nil then
        friendsAllowed = v3.friendsAllowed
    end

    v9.isChecked = friendsAllowed
    local v10 = true

    if v1 == DataStatus.Ready then
        v10 = v4
    end

    v9.isDisabled = v10
    v9.hasSaveFailed = v5
    v9.onActivated = v7
    v9.onHeightChanged = onHeightChanged

    return v9
end