-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.CustomForm.groupsFetch
-- Decompile time: 0.39 ms

local Parent = (script:FindFirstAncestor("GroupPeekSdui")).Parent
local HttpRequest = require(Parent.HttpRequest)

return HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 7; upvalues: HttpRequest (val); types: a1: string, a2: string
        return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
    end,
})