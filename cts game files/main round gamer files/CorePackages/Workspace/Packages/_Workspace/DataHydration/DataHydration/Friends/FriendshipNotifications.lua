-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.FriendshipNotifications
-- Decompile time: 2.91 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local RobloxEventReceiver = require(Parent.RealtimeDelivery).RobloxEventReceiver
local u10 = {
    Requested = "FriendshipRequested",
    Created = "FriendshipCreated",
    Destroyed = "FriendshipDestroyed",
    Declined = "FriendshipDeclined",
}
local u11 = nil

local function getRobloxEventReceiver() -- Line: 33; upvalues: u11 (ref), RobloxEventReceiver (val)
    if u11 == nil then
        u11 = RobloxEventReceiver.new(game:GetService("NotificationService"))
    end

    return u11
end

return {
    EventType = u10,
    observe = function(a1, a2)
        -- Line: 40
        -- upvalues: u11 (ref), RobloxEventReceiver (val), u10 (val)
        -- types: a1: function, a2: function
        if u11 == nil then
            u11 = RobloxEventReceiver.new(game:GetService("NotificationService"))
        end

        local u18 = u11:observeEvent(
            "FriendshipNotifications",
            function(a1_2) -- Line: 41; upvalues: a1 (val), a2 (val), u10 (upval)
                if type(a1_2) == "table" and a1_2.Type ~= nil then
                    local EventArgs = a1_2.EventArgs

                    if EventArgs ~= nil and EventArgs.UserId1 ~= nil and EventArgs.UserId2 ~= nil then
                        local v1 = a1()
                        local v2 = tostring(EventArgs.UserId1)
                        local v3 = tostring(EventArgs.UserId2)

                        if v1 == "" then
                            return
                        end

                        if v1 ~= v2 and v1 ~= v3 then
                            return
                        end

                        local v4 = {
                            eventType = a1_2.Type,
                            otherUserId = if v1 ~= v2 then v2 else v3,
                        }
                        local v5 = false

                        if a1_2.Type == u10.Requested then
                            v5 = v1 == v2
                        end

                        v4.isLocalUserSender = v5
                        a2(v4)
                    end
                end
            end
        )

        return function() -- Line: 65; upvalues: u18 (val)
            u18:disconnect()
        end
    end,
}