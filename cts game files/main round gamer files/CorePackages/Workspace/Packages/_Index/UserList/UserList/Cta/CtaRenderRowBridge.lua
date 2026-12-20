-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Cta.CtaRenderRowBridge
-- Decompile time: 0.68 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent

require(Parent.React)
require(UserList.Common.Types)

local useCtaRenderRow = require(UserList.Hooks.useCtaRenderRow)

return function(a1) -- Line: 22; upvalues: useCtaRenderRow (val); types: a1: table
    return a1.render((useCtaRenderRow(a1.ctaConfig, a1.renderRow)))
end