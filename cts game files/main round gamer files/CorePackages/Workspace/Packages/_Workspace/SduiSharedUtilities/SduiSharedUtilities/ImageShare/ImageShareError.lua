-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.ImageShare.ImageShareError
-- Decompile time: 1.57 ms

local u2 = table.freeze({
    Cancelled = "Cancelled",
    AlreadyInProgress = "AlreadyInProgress",
    NoHost = "NoHost",
    RenderTimeout = "RenderTimeout",
    CaptureError = "CaptureError",
})
local u3 = {}

function u3.__tostring(a1) -- Line: 29; types: a1: table
    return a1.message
end

return {
    Reason = u2,
    new = function(a1, a2) -- Line: 36; upvalues: u3 (val); types: a1: string, a2: string
        return (setmetatable(
            {reason = a1, message = a2},
            u3
        ))
    end,
    getReason = function(a1) -- Line: 42; upvalues: u2 (val)
        if typeof(a1) ~= "table" then
            return u2.CaptureError
        end

        local reason = a1.reason

        if reason ~= "Cancelled"
            and reason ~= "AlreadyInProgress"
            and reason ~= "NoHost"
            and reason ~= "RenderTimeout"
            and reason ~= "CaptureError" then
            return u2.CaptureError
        end

        return reason
    end,
}