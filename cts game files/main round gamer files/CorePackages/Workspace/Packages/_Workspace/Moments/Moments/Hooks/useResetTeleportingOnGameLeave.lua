-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useResetTeleportingOnGameLeave
-- Decompile time: 1.77 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local MessageBus = require(Parent.MessageBus).MessageBus
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)

local function gameLeaveMessageValidator(a1) -- Line: 27
    return typeof(a1) == "table"
end

return function()
    -- Line: 31
    -- upvalues: React (val), MessageBus (val), gameLeaveMessageValidator (val), GetMomentsPreferencesStore (val)
    React.useEffect(
        function()
            -- Line: 32
            -- upvalues: MessageBus (upval), gameLeaveMessageValidator (upval), GetMomentsPreferencesStore (upval)
            local u3 = MessageBus.Subscriber.new()
            local u8 = MessageBus.getMessageId("Game", "onGameLeave")

            u3:subscribe(
                {mid = u8, validateParams = gameLeaveMessageValidator},
                function(a1) -- Line: 38; upvalues: GetMomentsPreferencesStore (upval)
                    GetMomentsPreferencesStore(false).setTeleporting(false)
                end
            )

            return function() -- Line: 44; upvalues: u3 (val), u8 (val)
                u3:unsubscribeWithMsgId(u8)
            end
        end,
        {}
    )
end