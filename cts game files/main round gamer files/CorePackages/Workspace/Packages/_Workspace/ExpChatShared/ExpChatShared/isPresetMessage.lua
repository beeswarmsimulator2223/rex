-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.isPresetMessage
-- Decompile time: 0.44 ms

return function(a1) -- Line: 5; types: a1: table?
    if a1 == nil then
        return false
    end

    local presetId = a1.presetId
    local v1 = false

    if presetId ~= nil then
        v1 = presetId ~= ""
    end

    return v1
end