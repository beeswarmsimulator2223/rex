-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PopLatencyOverlay.PopLatencyOverlay.fetchAdminStatus
-- Decompile time: 2.73 ms

return function(a1, a2, a3, a4) -- Line: 3
    local v1 = string.match(a4, "^https?://[^.]+%.([^/]+)")

    if v1 == nil then
        return false
    end

    local v2 = a3:JSONDecode(
        (a2:PostAsyncFullUrl(
            string.format("https://apis.%s/profile-platform-api/v1/profiles/get", v1),
            a3:JSONEncode({
                profileType = "User",
                includeComponentOrdering = false,
                profileId = tostring(a1),
                components = {{component = "UserProfileHeader"}},
            }),
            Enum.ThrottlingPriority.Default,
            Enum.HttpContentType.ApplicationJson,
            Enum.HttpRequestType.Players
        ))
    )
    local UserProfileHeader = if type(v2) ~= "table" then
        nil
    else
        if type(v2.components) ~= "table" then nil else v2.components.UserProfileHeader
    local v3 = false

    if type(UserProfileHeader) == "table" then
        v3 = UserProfileHeader.isRobloxAdmin == true
    end

    return v3
end