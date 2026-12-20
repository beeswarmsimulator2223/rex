-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Helpers.getRestrictionType
-- Decompile time: 0.75 ms

local CorePackages = game:GetService("CorePackages")
require(CorePackages.Workspace.Packages.VoiceChat.createVoiceRestrictionController)

local Constants = require(script.Parent.Parent.Constants)

return function(a1) -- Line: 12; upvalues: Constants (val)
    if not a1 then
        return "Nudge"
    end

    if not a1.bannedUntil then
        return "PermanentBan"
    end

    if a1.banReason == Constants.BAN_REASON.NUDGE_V3 then
        return "NudgeBan"
    end

    return "TemporaryBan"
end