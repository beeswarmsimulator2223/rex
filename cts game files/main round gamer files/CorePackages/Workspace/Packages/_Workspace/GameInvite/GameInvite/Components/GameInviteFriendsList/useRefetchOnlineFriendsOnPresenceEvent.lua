-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteFriendsList.useRefetchOnlineFriendsOnPresenceEvent
-- Decompile time: 3.81 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local DataHydration = require(Parent.DataHydration)
local useRealtimeNamespace = require(Parent.RealtimeDelivery).useRealtimeNamespace
local UserModel = require(Parent.UserLib).Models.UserModel

require(script.Parent.GameInviteFriendRow)

local FIntGameInviteOnlineFriendsRefetchThrottleSec = require(GameInvite.Flags.FIntGameInviteOnlineFriendsRefetchThrottleSec)

local function isOfflineReport(a1) -- Line: 21; types: a1: table
    local PresenceReport = a1.PresenceReport
    local v1 = false

    if PresenceReport ~= nil then
        v1 = PresenceReport.userPresenceType == 0
    end

    return v1
end

local function hasListedFriendComeOnline(a1, a2) -- Line: 26; upvalues: UserModel (val); types: a1: table, a2: table
    local PresenceReport, v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = a2[tostring(j.UserId)]

        if v1 ~= nil and v1.presence == UserModel.PresenceType.OFFLINE then
            PresenceReport = j.PresenceReport
            v2 = false

            if PresenceReport ~= nil then
                v2 = PresenceReport.userPresenceType == 0
            end

            if not v2 then
                return true
            end
        end
    end

    return false
end

return function(a1)
    -- Line: 37
    -- upvalues: React (val), DataHydration (val), useRealtimeNamespace (val), hasListedFriendComeOnline (val)
    -- upvalues: FIntGameInviteOnlineFriendsRefetchThrottleSec (val)
    -- types: a1: table
    local u4 = React.useRef(a1)
    u4.current = a1
    local u9 = React.useRef(os.clock())
    local u13 = React.useRef(nil)
    local u18 = React.useCallback(
        function() -- Line: 44; upvalues: u13 (val), u9 (val), DataHydration (upval)
            u13.current = nil
            u9.current = os.clock()

            DataHydration.Friends.FriendsStore.get().RefetchOnlineFriends()
        end,
        {}
    )

    useRealtimeNamespace(
        "PresenceBulkNotifications",
        function(a1)
            -- Line: 50
            -- upvalues: u13 (val), hasListedFriendComeOnline (upval), u4 (val)
            -- upvalues: FIntGameInviteOnlineFriendsRefetchThrottleSec (upval), u9 (val), u18 (val)
            -- types: a1: table?
            if type(a1) == "table" and u13.current == nil then
                if not hasListedFriendComeOnline(a1, u4.current) then
                    return
                end

                local v1 = FIntGameInviteOnlineFriendsRefetchThrottleSec - (os.clock() - u9.current)

                if v1 <= 0 then
                    u18()
                    return
                end

                u13.current = task.delay(v1, u18)
            end
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 66; upvalues: u13 (val)
            return function() -- Line: 67; upvalues: u13 (upval)
                local current = u13.current

                if current ~= nil then
                    task.cancel(current)

                    u13.current = nil
                end
            end
        end,
        {}
    )
end