-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Commands.getPlayersFromString
-- Decompile time: 2.37 ms

local Parent = (script:FindFirstAncestor("ExpChatShared")).Parent
local Dictionary = require(Parent.llama).Dictionary

return function(a1, a2) -- Line: 12; upvalues: Dictionary (val); types: a2: string?
    if not a2 then
        return {}
    end

    assert(a2, "will exist")

    local v1 = string.lower(a2)

    if v1 and string.sub(v1, 1, 1) == "@" then
        local v2 = a1.byUsername[(string.sub(v1, 2))]

        if v2 then
            return {
                Dictionary.join(
                    a1.byUserId[v2],
                    {nameToDisplay = "@" .. a1.byUserId[v2].username}
                ),
            }
        end
    end

    return Dictionary.map(
        a1.byDisplayName[v1] or {},
        function(a1_2) -- Line: 28; upvalues: Dictionary (upval), a1 (val)
            return Dictionary.join(
                a1.byUserId[a1_2],
                {nameToDisplay = a1.byUserId[a1_2].displayName}
            )
        end
    )
end