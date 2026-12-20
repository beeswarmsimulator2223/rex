-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.MessageWriterContext
-- Decompile time: 1.13 ms

local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)

require(script.Parent.Message)

local u13 = React.createContext(nil)

return {
    Context = u13,
    Provider = function(a1) -- Line: 19; upvalues: React (val), u13 (val); types: a1: table
        return React.createElement(
            u13.Provider,
            {
                value = React.useMemo(
                    function() -- Line: 21; upvalues: a1 (val)
                        return {write = a1.upsertMessage, remove = a1.removeMessage}
                    end,
                    {a1.upsertMessage, a1.removeMessage}
                ),
            },
            a1.children
        )
    end,
    useMessageWriter = function() -- Line: 31; upvalues: React (val), u13 (val)
        return React.useContext(u13)
    end,
}