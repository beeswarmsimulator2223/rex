-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.Dictation.getDictationInputMode
-- Decompile time: 0.51 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local DictationInputMode = require(Parent.DictationCore.Constants).DictationInputMode

return function(a1) -- Line: 6; upvalues: DictationInputMode (val); types: a1: boolean?
    if a1 then
        return DictationInputMode.Hybrid
    end

    return nil
end