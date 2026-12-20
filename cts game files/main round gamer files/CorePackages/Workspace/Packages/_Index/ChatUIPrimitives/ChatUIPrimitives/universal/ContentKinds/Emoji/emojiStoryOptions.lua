-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.Emoji.emojiStoryOptions
-- Decompile time: 0.49 ms

local u0 = {
    ["grinning-face"] = "😀",
    ["waving-hand"] = "👋",
    ["thumbs-up"] = "👍",
    ["party-popper"] = "🎉",
}
return {
    names = {"grinning-face", "waving-hand", "thumbs-up", "party-popper"},
    unicodeOf = function(a1) -- Line: 11; upvalues: u0 (val); types: a1: string
        return u0[a1]
    end,
}