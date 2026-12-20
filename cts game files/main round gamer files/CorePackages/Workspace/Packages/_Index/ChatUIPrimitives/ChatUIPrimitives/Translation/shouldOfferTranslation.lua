-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Translation.shouldOfferTranslation
-- Decompile time: 0.45 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
require(ChatUIPrimitives.Types)

return function(a1, a2) -- Line: 13; types: a2: boolean
    if not a2 then
        return false
    end

    local translation = a1.translation
    local v1 = false

    if translation ~= nil then
        v1 = false

        if translation ~= "" then
            v1 = translation ~= a1.content
        end
    end

    return v1
end