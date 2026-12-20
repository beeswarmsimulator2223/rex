-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.SortingCallbacks.sortEmojiResultsCallback
-- Decompile time: 0.99 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local List = require(Parent.llama).List
local EmojiList = require(Parent.EmojiList)

return function(a1) -- Line: 6; upvalues: List (val), EmojiList (val)
    return List.sort(
        a1,
        function(a1, a2) -- Line: 10; upvalues: EmojiList (upval); types: a1: string, a2: string
            if EmojiList[a1].popularity == EmojiList[a2].popularity then
                return a1 < a2
            end

            return EmojiList[a1].popularity < EmojiList[a2].popularity
        end
    )
end