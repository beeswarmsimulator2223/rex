-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.System.OpenProfileQRCodePageBridge
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("SocialServerDrivenUi")).Parent
local u11 = require(Parent.AppCommonLib).Signal.new()

return {
    requestOpen = function(a1) -- Line: 18; upvalues: u11 (val); types: a1: table
        u11:fire(a1)
    end,
    subscribe = function(a1) -- Line: 22; upvalues: u11 (val); types: a1: function
        return u11:connect(a1)
    end,
}