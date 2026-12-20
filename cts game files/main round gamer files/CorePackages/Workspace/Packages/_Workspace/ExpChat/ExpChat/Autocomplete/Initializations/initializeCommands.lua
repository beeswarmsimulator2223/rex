-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.Initializations.initializeCommands
-- Decompile time: 2.49 ms

local TextChatService = game:GetService("TextChatService")
local Parent = script:FindFirstAncestor("ExpChat").Parent
local List = require(Parent.llama).List
local ExpChatShared = require(Parent.ExpChatShared)
local initialCommands = require(script.Parent.initialCommands)
local u23 = {}

local function getCommandKeys() -- Line: 10; upvalues: TextChatService (val), u23 (val)
    local v1 = {}

    for i, v in ipairs((TextChatService:GetDescendants())) do
        if v.ClassName == "TextChatCommand" and string.sub(v.PrimaryAlias, 1, 1) == "/" then
            if v.AutocompleteVisible then
                table.insert(v1, v.PrimaryAlias)
            end

            table.insert(u23, v)
        end
    end

    return v1
end

return function(a1)
    -- Line: 25
    -- upvalues: getCommandKeys (val), List (val), ExpChatShared (val), initialCommands (val), u23 (val)
    List.map(
        getCommandKeys(),
        function(a1_2) -- Line: 27; upvalues: a1 (val)
            a1.trie:insert(a1_2)
        end
    )

    for i, j in ExpChatShared.Commands.getVirtualLocalEnabledCommands() do
        for k, n in j.alias do
            a1.trie:insert(n)
        end
    end

    initialCommands(u23)

    return a1.trie
end