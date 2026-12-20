-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.InExperience.resolveSuccessIdentity
-- Decompile time: 2.19 ms

local function isBlank(a1) -- Line: 26; types: a1: string?
    local v1 = true

    if a1 ~= nil then
        v1 = a1 == ""
    end

    return v1
end

return function(a1, a2) -- Line: 30; types: a1: table?, a2: table
    local username_2

    if not a1 then
        username_2 = nil
    else
        local username = a1.username
        local v1 = true

        if username ~= nil then
            v1 = username == ""
        end

        username_2 = if v1 then nil else a1.username
    end

    local username_3 = username_2 or a2.username or ""
    local v2 = false

    if username_2 ~= nil then
        v2 = username_2 ~= a2.username
    end

    local displayName = if not a1 then nil else a1.displayName
    local v3 = true

    if displayName ~= nil then
        v3 = displayName == ""
    end

    if v3 then
        displayName = if not v2 then a2.displayName else username_3
    end

    return {username = username_3, displayName = displayName, didUsernameChange = v2}
end