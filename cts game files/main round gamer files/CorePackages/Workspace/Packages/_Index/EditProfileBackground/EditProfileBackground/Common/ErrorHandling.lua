-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Common.ErrorHandling
-- Decompile time: 2.03 ms

local u0 = {
    BAD_REQUEST = 400,
    UNAUTHORIZED = 401,
    FORBIDDEN = 403,
    NOT_FOUND = 404,
    INTERNAL_SERVER_ERROR = 500,
    BAD_GATEWAY = 502,
    SERVICE_UNAVAILABLE = 503,
}
local u1 = {
    TIMEOUT = "timeout",
    AUTHENTICATION = "authentication",
    PERMISSION = "permission",
    VALIDATION = "validation",
    SERVER_ERROR = "server_error",
    NETWORK = "network",
    UNKNOWN = "unknown",
}
local u2 = {
    [u1.TIMEOUT] = "Request timed out. Please try again.",
    [u1.AUTHENTICATION] = "Authentication failed. Please log in again.",
    [u1.PERMISSION] = "You don't have permission to update this profile.",
    [u1.VALIDATION] = "Invalid request. Please check your input.",
    [u1.SERVER_ERROR] = "Server error. Please try again later.",
    [u1.NETWORK] = "Network error. Please check your connection and try again.",
    [u1.UNKNOWN] = "An unexpected error occurred. Please try again.",
}
local u17 = {
    SAVE_BACKGROUND = "Failed to save background",
    LOAD_BACKGROUND = "Failed to load background",
    UPDATE_PROFILE = "Failed to update profile",
}

local function getErrorType(a1) -- Line: 37; upvalues: u1 (val), u0 (val)
    if typeof(a1) ~= "table" then
        if typeof(a1) == "string" then
            if string.find(string.lower(a1), "timeout") then
                return u1.TIMEOUT
            end

            if not string.find(string.lower(a1), "network")
                and not string.find(string.lower(a1), "connection") then
                return u1.UNKNOWN
            end

            return u1.NETWORK
        end

        return u1.UNKNOWN
    end

    if a1.message and string.find(string.lower(a1.message), "timeout") then
        return u1.TIMEOUT
    end

    local StatusCode = a1.StatusCode or a1.statusCode

    if StatusCode then
        if StatusCode == u0.UNAUTHORIZED then
            return u1.AUTHENTICATION
        end

        if StatusCode == u0.FORBIDDEN then
            return u1.PERMISSION
        end

        if StatusCode == u0.BAD_REQUEST then
            return u1.VALIDATION
        end

        if u0.INTERNAL_SERVER_ERROR <= StatusCode then
            return u1.SERVER_ERROR
        end
    end

    return u1.UNKNOWN
end

return {
    HttpStatusCode = u0,
    ErrorType = u1,
    ERROR_MESSAGES = u2,
    DEFAULT_ERROR_MESSAGES = u17,
    getErrorType = getErrorType,
    getErrorMessage = function(a1, a2) -- Line: 66; upvalues: getErrorType (val), u2 (val), u17 (val)
        local v1 = u2[getErrorType(a1)]

        if a2 and u17[a2] then
            return v1 or u17[a2]
        end

        return v1 or u17.SAVE_BACKGROUND
    end,
}