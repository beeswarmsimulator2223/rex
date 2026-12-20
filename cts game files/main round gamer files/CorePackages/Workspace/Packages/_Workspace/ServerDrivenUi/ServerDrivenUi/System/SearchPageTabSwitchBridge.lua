-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.System.SearchPageTabSwitchBridge
-- Decompile time: 1.32 ms

local Parent = (script:FindFirstAncestor("ServerDrivenUi")).Parent
local u11 = require(Parent.AppCommonLib).Signal.new()

return {
    switchTab = function(a1, a2) -- Line: 22; upvalues: u11 (val); types: a1: string, a2: string
        u11:fire(a1, a2)
    end,
    connect = function(a1) -- Line: 26; upvalues: u11 (val); types: a1: function
        return u11:connect(a1)
    end,
}