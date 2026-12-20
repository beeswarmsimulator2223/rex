-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatJoinIntent.ExpChatJoinIntent.parseNotificationTypes
-- Decompile time: 1.55 ms

local function trim(a1) -- Line: 8; types: a1: string
    return (string.match(a1, "^%s*(.-)%s*$"))
end

return function(a1) -- Line: 12; types: a1: string
    local v1, v2, v3, v4
    local v5 = {}

    for i, j in string.split(a1, ",") do
        v2, v3 = string.match(j, "^([^=]*)=(.*)$")
        v4 = string.match(v2 or j, "^%s*(.-)%s*$")

        if v4 ~= "" then
            v1 = if not v3 then "" else string.match(v3, "^%s*(.-)%s*$")
            v5[v4] = {chatTarget = if v1 == "" then nil else v1}
        end
    end

    return v5
end