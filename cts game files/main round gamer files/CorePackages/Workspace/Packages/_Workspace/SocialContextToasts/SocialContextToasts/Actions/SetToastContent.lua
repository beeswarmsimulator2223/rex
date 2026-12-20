-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialContextToasts.SocialContextToasts.Actions.SetToastContent
-- Decompile time: 0.99 ms

local SocialContextToasts = script:FindFirstAncestor("SocialContextToasts")
local Parent = SocialContextToasts.Parent
local Rodux = require(Parent.Rodux)

require(SocialContextToasts.ToastRoot)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 7
        return {toastContent = a1}
    end
)