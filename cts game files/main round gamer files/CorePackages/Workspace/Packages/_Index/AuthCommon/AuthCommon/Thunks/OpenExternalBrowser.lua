-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.OpenExternalBrowser
-- Decompile time: 0.70 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local ArgCheck = require(Parent.ArgCheck)

return function(a1, a2) -- Line: 5; upvalues: ArgCheck (val)
    ArgCheck.isNotNil(a1, "linking")
    ArgCheck.isType(a2, "string", "url")
    a1:openURL(a2)
end