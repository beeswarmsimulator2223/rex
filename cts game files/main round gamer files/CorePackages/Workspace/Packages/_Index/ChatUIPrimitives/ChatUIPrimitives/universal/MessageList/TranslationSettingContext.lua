-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.TranslationSettingContext
-- Decompile time: 0.92 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local React = require(Parent.React)
local u11 = React.createContext(false)

return {
    Context = u11,
    useIsTranslationSettingEnabled = function() -- Line: 7; upvalues: React (val), u11 (val)
        return React.useContext(u11)
    end,
}