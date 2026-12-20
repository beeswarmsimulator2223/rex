-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusToast.PostStatusToastEventReceiver
-- Decompile time: 1.04 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local sendrPostStatusToast = require(script.Parent.sendrPostStatusToast)

return function() -- Line: 14; upvalues: React (val), sendrPostStatusToast (val)
    React.useEffect(
        function() -- Line: 15; upvalues: sendrPostStatusToast (upval)
            return sendrPostStatusToast.listen(function(a1) -- Line: 16; upvalues: sendrPostStatusToast (upval)
                if not sendrPostStatusToast.isFailure(a1) then
                    sendrPostStatusToast.dismiss(a1)
                end
            end)
        end,
        {}
    )
    return nil
end