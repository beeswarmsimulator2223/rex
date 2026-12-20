-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Analytics.reportViewCta
-- Decompile time: 1.37 ms

local UserList = script:FindFirstAncestor("UserList")
local Enums = require(UserList.Common.Enums)

require(UserList.Common.Types)

local telemetryEmitter = require(UserList.Analytics.telemetryEmitter)
local userListInteractionEvent = require(UserList.Analytics.userListInteractionEvent)
local ButtonTypes = Enums.ButtonTypes

return function(a1) -- Line: 24; upvalues: ButtonTypes (val), telemetryEmitter (val), userListInteractionEvent (val)
    if a1 == nil then
        return
    end

    pcall(
        telemetryEmitter.emit,
        userListInteractionEvent,
        {
            eventName = "ViewCta",
            eventContext = a1.surface,
            subpage = a1.subpage,
            buttonType = ButtonTypes.View,
        }
    )
end