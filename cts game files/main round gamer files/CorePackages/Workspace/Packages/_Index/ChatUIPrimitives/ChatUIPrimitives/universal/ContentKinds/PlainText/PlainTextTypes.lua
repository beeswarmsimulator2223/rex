-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.PlainText.PlainTextTypes
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local t = require(Parent.t)
local v1 = t.interface({text = t.string, locale = t.optional(t.string)})

return {
    isValid = t.interface({
        fallbackText = t.string,
        displayText = v1,
        translatedText = t.optional(v1),
        originalText = t.optional(v1),
        wasRewritten = t.boolean,
    }),
    isValidDraft = t.strictInterface({text = t.string}),
}