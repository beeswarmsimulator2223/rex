-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.MessageDisplayStore.useMessageDisplayStore
-- Decompile time: 0.93 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)

require(Parent.Signals)

local createMessageDisplayStore = require(script.Parent.createMessageDisplayStore)

return function(a1, a2) -- Line: 22; upvalues: React (val), createMessageDisplayStore (val); types: a2: string?
    return React.useMemo(
        function() -- Line: 26; upvalues: createMessageDisplayStore (upval), a1 (val), a2 (val)
            return createMessageDisplayStore(a1, a2)
        end,
        {a1, a2}
    )
end