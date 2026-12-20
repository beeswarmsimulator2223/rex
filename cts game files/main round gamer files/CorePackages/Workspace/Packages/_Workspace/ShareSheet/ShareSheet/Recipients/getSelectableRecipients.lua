-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.getSelectableRecipients
-- Decompile time: 0.86 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
require(ShareSheet.Recipients.Recipient)

return function(a1, a2) -- Line: 8; types: a1: table, a2: table
    local v1 = {}

    for i, j in a1 do
        v1[j.id] = true
    end

    local v2 = table.clone(a1)

    for k, n in a2 do
        if not v1[n.id] then
            table.insert(v2, n)
        end
    end

    return v2
end