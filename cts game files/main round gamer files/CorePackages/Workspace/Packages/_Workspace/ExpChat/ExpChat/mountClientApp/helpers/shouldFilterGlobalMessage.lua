-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.helpers.shouldFilterGlobalMessage
-- Decompile time: 0.95 ms

return function(a1, a2, a3) -- Line: 3; types: a1: userdata, a3: number?
    local TextSource = a1.TextSource

    if not TextSource then
        return false
    end

    if a3 and TextSource.UserId == a3 then
        return false
    end

    local v1 = string.lower(TextSource.Username or "")
    local v2 = string.lower(TextSource.DisplayName or "")

    return not (v1 == "") and a2.isUsernameMuted(v1)
        or not (v2 == "") and a2.isDisplayNameMuted(v2)
            or a2.isUserIdMuted(TextSource.UserId)
end