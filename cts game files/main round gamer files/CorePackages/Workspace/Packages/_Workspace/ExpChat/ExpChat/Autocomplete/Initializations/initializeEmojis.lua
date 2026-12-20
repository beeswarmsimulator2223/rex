-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.Initializations.initializeEmojis
-- Decompile time: 1.07 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local List = require(Parent.llama).List
local u19 = (require(Parent.llama)).Dictionary.keys((require(Parent.EmojiList)))

return function(a1) -- Line: 9; upvalues: u19 (val), List (val)
    if not a1.trie.setKeys then
        List.map(
            u19,
            function(a1_2) -- Line: 14; upvalues: a1 (val)
                a1.trie:insert(a1_2)
            end
        )
    else
        a1.trie:setKeys(u19)
    end

    return a1.trie
end