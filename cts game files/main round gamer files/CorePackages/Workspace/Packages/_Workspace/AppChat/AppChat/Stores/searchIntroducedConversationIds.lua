-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.searchIntroducedConversationIds
-- Decompile time: 1.60 ms

local u0 = {}
return {
    add = function(a1) -- Line: 19; upvalues: u0 (ref); types: a1: string
        u0[a1] = true
    end,
    remove = function(a1) -- Line: 23; upvalues: u0 (ref); types: a1: string
        u0[a1] = nil
    end,
    has = function(a1) -- Line: 27; upvalues: u0 (ref); types: a1: string
        return u0[a1] == true
    end,
    clear = function() -- Line: 31; upvalues: u0 (ref)
        u0 = {}
    end,
}