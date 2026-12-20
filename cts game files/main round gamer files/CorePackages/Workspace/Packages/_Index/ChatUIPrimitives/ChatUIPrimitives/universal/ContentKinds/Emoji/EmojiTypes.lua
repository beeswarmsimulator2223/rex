-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.Emoji.EmojiTypes
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local t = require(Parent.t)

return {
    isValid = t.interface({
        emojiId = t.string,
        unicode = t.optional(t.string),
        name = t.optional(t.string),
        fallbackText = t.optional(t.string),
    }),
    isValidDraft = t.strictInterface({emojiId = t.string, unicode = t.string}),
}