-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCommon.FriendsCommon.Hooks.useDecoratedTrustedConnections
-- Decompile time: 4.31 ms

local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)
local FFlagConnectionManagementChips = SharedFlags.FFlagConnectionManagementChips
local FFlagFriendsDeepLinkScrollToCandidates = SharedFlags.FFlagFriendsDeepLinkScrollToCandidates
local DataHydration = require(Parent.DataHydration)

require(Parent.GraphQLServer)

local u30 = if not FFlagConnectionManagementChips then
    nil
else
    DataHydration.TrustedConnections.TrustedConnectionsStore.get()

return function(a1)
    -- Line: 18
    -- upvalues: FFlagConnectionManagementChips (val), FFlagFriendsDeepLinkScrollToCandidates (val), u30 (val)
    -- upvalues: SignalsReact (val), React (val), Cryo (val), DataHydration (val)
    -- types: a1: table?
    if not FFlagConnectionManagementChips then
        if FFlagFriendsDeepLinkScrollToCandidates then
            return {isLoading = false, friends = {}}
        end

        return nil
    end

    local v1 = u30.getUserTrustedConnections()
    local u12 = SignalsReact.useSignalState(v1.data)
    local v2 = if not FFlagFriendsDeepLinkScrollToCandidates then
        nil
    else
        SignalsReact.useSignalState(v1.status)
    local v3 = {a1}
    local u25 = React.useMemo(
        function() -- Line: 32; upvalues: a1 (val)
            if not a1 then
                return {}
            end

            local v1 = {}

            for i, j in a1 do
                v1[j.id] = true
            end

            return v1
        end,
        v3
    )
    local v4 = {u12}
    local u32 = React.useMemo(
        function() -- Line: 44; upvalues: u12 (val)
            if not u12 then
                return {}
            end

            local v1 = {}

            for i, j in u12 do
                v1[j.id] = true
            end

            return v1
        end,
        v4
    )
    local v5 = {u32, u12, u25}
    v3 = React.useMemo(
        function() -- Line: 56; upvalues: u12 (val), Cryo (upval), a1 (val), u32 (val), u25 (val)
            if not u12 then
                return {}
            end

            return Cryo.List.join(
                Cryo.List.filter(
                    a1 or {},
                    function(a1) -- Line: 61; upvalues: u32 (upval)
                        return u32[a1.id] == true
                    end
                ),
                (Cryo.List.filter(
                    u12,
                    function(a1) -- Line: 65; upvalues: u25 (upval)
                        return u25[a1.id] ~= true
                    end
                ))
            )
        end,
        v5
    )

    if not FFlagFriendsDeepLinkScrollToCandidates then
        return v3
    end

    return {friends = v3, isLoading = v2 == DataHydration.DataStatus.NotReady}
end