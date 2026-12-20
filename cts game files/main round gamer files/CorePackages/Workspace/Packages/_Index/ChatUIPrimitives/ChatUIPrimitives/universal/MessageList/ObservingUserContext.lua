-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.ObservingUserContext
-- Decompile time: 0.38 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local React = require(Parent.React)
local u11 = React.createContext(nil)

return {
    Context = u11,
    useObservingUserId = function() -- Line: 7; upvalues: React (val), u11 (val)
        return React.useContext(u11)
    end,
}