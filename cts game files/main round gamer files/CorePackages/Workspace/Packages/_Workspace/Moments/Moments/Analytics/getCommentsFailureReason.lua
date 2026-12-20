-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.getCommentsFailureReason
-- Decompile time: 1.83 ms

local u0 = {
    AuthenticationRequired = "authentication_required",
    CommentsEndpointDisabled = "endpoint_disabled",
    CommentsDisabledByCreator = "comments_disabled",
    MomentUnavailable = "moment_unavailable",
    MomentNotFound = "moment_unavailable",
    MomentNotVisible = "moment_unavailable",
    ViewerNotEligibleToRead = "not_eligible",
    ViewerNotEligibleToWrite = "not_eligible",
    TextFilterRejected = "text_rejected",
    RateLimited = "rate_limited",
    InvalidCursor = "invalid_cursor",
    InvalidRequest = "invalid_request",
}
return function(a1, a2) -- Line: 17; upvalues: u0 (val); types: a1: string?, a2: number?
    if a1 ~= nil and u0[a1] ~= nil then
        return u0[a1]
    end

    if a2 ~= 408 and a2 ~= 504 then
        if a2 == 429 then
            return "rate_limited"
        end

        if a2 == 401 then
            return "authentication_required"
        end

        if a2 ~= nil and a2 >= 500 then
            return "server_error"
        end

        if a2 ~= nil and a2 >= 400 then
            return "request_rejected"
        end

        if a2 ~= nil then
            return (("unknown_%*"):format(a2))
        end

        return "unknown"
    end

    return "timeout"
end