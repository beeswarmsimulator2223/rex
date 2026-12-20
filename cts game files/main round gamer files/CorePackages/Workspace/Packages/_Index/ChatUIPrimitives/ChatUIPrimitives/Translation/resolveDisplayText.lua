-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Translation.resolveDisplayText
-- Decompile time: 0.35 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
require(ChatUIPrimitives.Types)

return function(a1, a2) -- Line: 17; types: a2: boolean
    if a2 and a1.translation ~= nil and a1.translation ~= "" then
        return a1.translation
    end

    return a1.content
end