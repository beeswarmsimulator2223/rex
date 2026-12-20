-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Utils.getCaptureKey
-- Decompile time: 1.19 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
require(CoreScriptsPlayerFeedback.CaptureTypes)

return function(a1) -- Line: 8
    if a1.CaptureTime ~= nil then
        return (("%*_%*"):format(a1.LocalId, a1.CaptureTime.UnixTimestampMillis))
    end

    if a1.LocalId ~= nil then
        return (tostring(a1.LocalId))
    end

    return (tostring(a1))
end