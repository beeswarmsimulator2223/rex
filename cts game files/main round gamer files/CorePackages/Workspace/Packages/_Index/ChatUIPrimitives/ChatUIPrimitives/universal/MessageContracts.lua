-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageContracts
-- Decompile time: 0.48 ms

local Types = require(script.Parent.Types)
return {
    isValidMessage = function(a1) -- Line: 19; upvalues: Types (val)
        return Types.isValidMessage(a1) == true
    end,
    isValidMessageDraft = function(a1) -- Line: 23; upvalues: Types (val)
        return Types.isValidMessageDraft(a1) == true
    end,
}