-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.getDefaultTabName
-- Decompile time: 1.03 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local isGlobalTabFirst = require(ExpChat.isGlobalTabFirst)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)

return function(a1)
    -- Line: 20
    -- upvalues: FFlagExpChatGlobalTabDefault (val), isGlobalTabFirst (val)
    -- types: a1: table
    if FFlagExpChatGlobalTabDefault and isGlobalTabFirst() and a1.RBXGlobal ~= nil then
        return "RBXGlobal"
    end

    if a1.RBXGeneral ~= nil then
        return "RBXGeneral"
    end

    return nil
end