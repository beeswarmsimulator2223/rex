-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Utils.PresenceHelpers
-- Decompile time: 5.58 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent

require(UserSearch.Common.LocalTypes)

local PresenceType = require(UserSearch.Rodux.RoduxPresence).Enums.PresenceType
local FFlagUserSearchPresenceStoreMigration = require(UserSearch.Flags.FFlagUserSearchPresenceStoreMigration)
local PresenceType_2 = if not FFlagUserSearchPresenceStoreMigration then
    nil
else
    require(Parent.DataHydration).Presence.PresenceEnums.PresenceType

return {
    isUserOnline = function(a1)
        -- Line: 13
        -- upvalues: FFlagUserSearchPresenceStoreMigration (val), PresenceType_2 (val), PresenceType (val)
        local v1

        if FFlagUserSearchPresenceStoreMigration then
            v1 = true

            if a1 ~= PresenceType_2.Online then
                v1 = true

                if a1 ~= PresenceType_2.InStudio then
                    v1 = a1 == PresenceType_2.InGame
                end
            end

            return v1
        end

        v1 = true

        if a1 ~= PresenceType.Online then
            v1 = true

            if a1 ~= PresenceType.InStudio then
                v1 = a1 == PresenceType.InGame
            end
        end

        return v1
    end,
    isUserInGame = function(a1)
        -- Line: 29
        -- upvalues: FFlagUserSearchPresenceStoreMigration (val), PresenceType_2 (val), PresenceType (val)
        if a1 and a1.universeId then
            if FFlagUserSearchPresenceStoreMigration then
                return a1.userPresenceType == PresenceType_2.InGame
            end

            return a1.userPresenceType == PresenceType.InGame
        end

        return false
    end,
}