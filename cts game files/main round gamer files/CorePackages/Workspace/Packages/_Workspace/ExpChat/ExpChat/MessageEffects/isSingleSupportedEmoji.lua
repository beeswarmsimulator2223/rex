-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.MessageEffects.isSingleSupportedEmoji
-- Decompile time: 2.83 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local EmojiList = require(Parent.EmojiList)
local u14 = game:DefineFastString("ExpChatLargerSingularEmojiBlacklist", "")
local u17 = utf8.char(65039)

local function stripPresentationSelectors(a1) -- Line: 26; upvalues: u17 (val); types: a1: string
    return (string.gsub(a1, u17, ""))
end

local function getBlacklistedEmojiNames() -- Line: 30; upvalues: u14 (val)
    local v1 = {}

    for i in string.gmatch(u14, "[^,%s]+") do
        v1[i] = true
    end

    return v1
end

local u20 = nil

local function getSupportedEmojis() -- Line: 40; upvalues: u20 (ref), u14 (val), EmojiList (val), u17 (val)
    if not u20 then
        local base
        local v1 = {}

        for i in string.gmatch(u14, "[^,%s]+") do
            v1[i] = true
        end

        local v2 = {}

        for j, k in EmojiList do
            if not v1[j] then
                base = k.base
                v2[string.gsub(base, u17, "")] = true
            end
        end

        u20 = v2
    end

    return u20
end

return function(a1) -- Line: 54; upvalues: getSupportedEmojis (val), u17 (val); types: a1: string
    local v1 = string.match(a1, "^%s*(.-)%s*$")
    return getSupportedEmojis()[string.gsub(v1, u17, "")] == true
end