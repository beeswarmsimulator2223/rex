-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Containers.PlatformLeaderboardContainer
-- Decompile time: 3.55 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local PlatformLeaderboardsClient = require(Parent.PlatformLeaderboardsClient)
local SharedFlags = require(Parent.SharedFlags)
local PlatformLeaderboardStoreContext = require(Parent_2.Common.PlatformLeaderboardStoreContext)
local FFlagPlatformLeaderboardPersistStoreOnRemount = SharedFlags.FFlagPlatformLeaderboardPersistStoreOnRemount
local PlatformLeaderboardClientStore = PlatformLeaderboardsClient.PlatformLeaderboardClientStore

return React.memo(function(a1)
    -- Line: 19
    -- upvalues: FFlagPlatformLeaderboardPersistStoreOnRemount (val), PlatformLeaderboardsClient (val), React (val)
    -- upvalues: PlatformLeaderboardClientStore (val), PlatformLeaderboardStoreContext (val)
    -- types: a1: table
    local v1 = nil

    if FFlagPlatformLeaderboardPersistStoreOnRemount and a1.store == nil then
        v1 = PlatformLeaderboardsClient.getPlatformLeaderboardClientStore()
    end

    local u13 = React.useMemo(
        function()
            -- Line: 26
            -- upvalues: FFlagPlatformLeaderboardPersistStoreOnRemount (upval), a1 (val)
            -- upvalues: PlatformLeaderboardClientStore (upval)
            if not FFlagPlatformLeaderboardPersistStoreOnRemount
                and a1.store == nil
                and PlatformLeaderboardClientStore then
                return PlatformLeaderboardClientStore.new()
            end

            return nil
        end,
        {}
    )
    local v2 = {u13}

    React.useEffect(
        function() -- Line: 34; upvalues: FFlagPlatformLeaderboardPersistStoreOnRemount (upval), u13 (val)
            return function()
                -- Line: 35
                -- upvalues: FFlagPlatformLeaderboardPersistStoreOnRemount (upval), u13 (upval)
                if not FFlagPlatformLeaderboardPersistStoreOnRemount and u13 then
                    u13:destroy()
                end
            end
        end,
        v2
    )

    local store = a1.store or v1 or u13

    if store == nil then
        return a1.children
    end

    return React.createElement(
        PlatformLeaderboardStoreContext.Provider,
        {value = store},
        a1.children
    )
end)