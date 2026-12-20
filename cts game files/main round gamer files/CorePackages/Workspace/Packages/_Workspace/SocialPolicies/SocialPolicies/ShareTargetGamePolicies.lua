-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialPolicies.SocialPolicies.ShareTargetGamePolicies
-- Decompile time: 0.52 ms

return function(a1) -- Line: 2
    return {
        shouldShowCreatorName = function() -- Line: 4; upvalues: a1 (val)
            local ShowShareTargetGameCreator = a1.ShowShareTargetGameCreator

            if ShowShareTargetGameCreator ~= nil then
                return ShowShareTargetGameCreator
            end

            return false
        end,
    }
end