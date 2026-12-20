-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.getAutocompletePlayersFromString
-- Decompile time: 2.06 ms

local Parent = script:FindFirstAncestor("ExpChatShared").Parent
local Dictionary = require(Parent.llama).Dictionary
local List = (require(Parent.llama)).List

return function(a1, a2) -- Line: 12; upvalues: Dictionary (val), List (val); types: a2: string
    local v1 = {}
    local v2 = string.lower(a2)

    if string.sub(v2, 1, 1) ~= "@" then
        local u25 = v2

        for k, v in pairs(
            (Dictionary.filter(
                a1.byDisplayName,
                function(a1, a2) -- Line: 22; upvalues: u25 (val)
                    return string.find(a2, "^" .. u25) ~= nil
                end
            ))
        ) do
            for i, i2 in ipairs(v) do
                table.insert(v1, i2)
            end
        end
    else
        local u15 = string.sub(v2, 2)
        v1 = Dictionary.values(
            Dictionary.filter(
                a1.byUsername,
                function(a1, a2) -- Line: 17; upvalues: u15 (val)
                    return string.find(a2, "^" .. u15) ~= nil
                end
            )
        )
    end

    return List.map(
        v1,
        function(a1_2) -- Line: 33; upvalues: a1 (val)
            return a1.byUserId[tostring(a1_2)]
        end
    )
end