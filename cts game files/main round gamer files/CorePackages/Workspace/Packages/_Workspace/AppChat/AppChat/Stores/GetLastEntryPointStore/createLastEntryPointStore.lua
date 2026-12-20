-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetLastEntryPointStore.createLastEntryPointStore
-- Decompile time: 2.00 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.Signals)
require(Parent.SocialCommon)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local trackChatLanding = require(AppChat.Telemetry.trackChatLanding)

return function()
    -- Line: 23
    -- upvalues: createSessionScopedSignal (val), FFlagAppChatPerfTracking (val), trackChatLanding (val)
    local NotSet_2, NotSet = createSessionScopedSignal("NotSet")
    return {
        getLastEntryPoint = NotSet_2,
        enteredChatFromEntryPoint = function(a1) -- Line: 26; upvalues: FFlagAppChatPerfTracking (upval), trackChatLanding (upval), NotSet (val)
            if FFlagAppChatPerfTracking then
                trackChatLanding(a1)
            end

            NotSet(a1 or "NotSet")
        end,
        reset = function() -- Line: 35; upvalues: NotSet (val)
            NotSet("NotSet")
        end,
    }
end