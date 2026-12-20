-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Audio.classifyTTSError
-- Decompile time: 0.68 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
require(MomentsCreation.Types.CreationFlowTypes)

local FFlagMomentsTTSTooManyDigitsError = require(MomentsCreation.Flags.FFlagMomentsTTSTooManyDigitsError)
local u13 = {
    FilteredText = "moderated",
    FilteredAudio = "moderated",
    NotEnoughQuota = "quotaExceeded",
    ["Rate limited by the client"] = "quotaExceeded",
    Timeout = "timeout",
}

return function(a1) -- Line: 34; upvalues: FFlagMomentsTTSTooManyDigitsError (val), u13 (val); types: a1: string?
    if a1 == nil then
        return "failure"
    end

    if FFlagMomentsTTSTooManyDigitsError and a1 == "TooManyDigits" then
        return "tooManyDigits"
    end

    return u13[a1] or "failure"
end