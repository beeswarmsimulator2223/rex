-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.DeeplinkTapListeners
-- Decompile time: 2.49 ms

local NotificationsCommon = script:FindFirstAncestor("NotificationsCommon")
local Logger = require(NotificationsCommon.Logger)
local u8 = {}

local function logListenerError(a1) -- Line: 30; upvalues: Logger (val)
    Logger:error("DeeplinkTapListeners: a listener failed: {}", (tostring(a1)))
end

return {
    connect = function(a1) -- Line: 34; upvalues: u8 (val); types: a1: function
        local u1 = {connected = true, listener = a1}
        table.insert(u8, u1)

        return function() -- Line: 37; upvalues: u1 (val), u8 (upval)
            if not u1.connected then
                return
            end

            u1.connected = false
            local v1 = table.find(u8, u1)

            if v1 then
                table.remove(u8, v1)
            end
        end
    end,
    notify = function(a1) -- Line: 49; upvalues: u8 (val), logListenerError (val); types: a1: table
        for i, j in table.clone(u8) do
            if j.connected then
                xpcall(j.listener, logListenerError, a1)
            end
        end
    end,
}