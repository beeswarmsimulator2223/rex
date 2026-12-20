-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileCtaService.ProfileCtaService.createProfileCTAEventListener
-- Decompile time: 2.59 ms

local NotificationService = game:GetService("NotificationService")
local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("ProfileCtaService").Parent
local u22 = require(Parent.RealtimeDelivery).RobloxEventReceiver.new(NotificationService)
local getLocalPlayerUserId = require(Parent.DataHydration).DataHydrationUtils.getLocalPlayerUserId
local Constants = require(script.Parent.Constants)

return function(a1)
    -- Line: 24
    -- upvalues: getLocalPlayerUserId (val), Players (val), u22 (val), Constants (val)
    -- types: a1: function
    local u2 = getLocalPlayerUserId()
    local u11 = (Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
        -- Line: 27
        -- upvalues: getLocalPlayerUserId (upval), u2 (ref)
        local v1 = getLocalPlayerUserId()

        if v1 ~= u2 then
            u2 = v1
        end
    end)
    local u18 = u22:observeEvent(
        Constants.FRIENDSHIP_NOTIFICATIONS,
        function(a1_2) -- Line: 36; upvalues: u2 (ref), a1 (val); types: a1_2: table
            if a1_2.EventArgs and a1_2.EventArgs.UserId1 and a1_2.EventArgs.UserId2 then
                a1(if (tostring(u2)) ~= tostring(a1_2.EventArgs.UserId1) then tostring(a1_2.EventArgs.UserId1) else tostring(a1_2.EventArgs.UserId2))
            end
        end
    )
    local u25 = u22:observeEvent(
        Constants.PRESENCE_BULK_NOTIFICATIONS,
        function(a1_2) -- Line: 50; upvalues: a1 (val); types: a1_2: table
            if a1_2 and type(a1_2) == "table" then
                for i, v in ipairs(a1_2) do
                    if v and v.UserId then
                        a1((tostring(v.UserId)))
                    end
                end
            end
        end
    )

    return function() -- Line: 63; upvalues: u11 (ref), u18 (ref), u25 (ref)
        if u11 then
            u11:Disconnect()

            u11 = nil
        end

        if u18 then
            u18:disconnect()

            u18 = nil
        end

        if u25 then
            u25:disconnect()

            u25 = nil
        end
    end
end