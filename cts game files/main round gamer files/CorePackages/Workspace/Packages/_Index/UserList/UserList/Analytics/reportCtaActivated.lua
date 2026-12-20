-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Analytics.reportCtaActivated
-- Decompile time: 1.24 ms

local UserList = script:FindFirstAncestor("UserList")
require(UserList.Common.Types)

local telemetryEmitter = require(UserList.Analytics.telemetryEmitter)
local userListInteractionEvent = require(UserList.Analytics.userListInteractionEvent)

return function(a1, a2, a3, a4)
    -- Line: 18
    -- upvalues: telemetryEmitter (val), userListInteractionEvent (val)
    -- types: a3: string, a4: number?
    if a1 == nil then
        return
    end

    pcall(
        telemetryEmitter.emit,
        userListInteractionEvent,
        {
            eventName = "CtaActivated",
            eventContext = a1.surface,
            subpage = a1.subpage,
            buttonType = a2,
            targetUserId = a3,
            absolutePosition = a4,
        }
    )
end