-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialPolicies.SocialPolicies.SharePolicies
-- Decompile time: 1.37 ms

local Parent = script.Parent.Parent
local isSubjectToDesktopPolicies = require(Parent.SharedFlags).isSubjectToDesktopPolicies

return function(a1) -- Line: 5; upvalues: isSubjectToDesktopPolicies (val)
    return {
        getAccountProviderName = function() -- Line: 7; upvalues: a1 (val)
            return a1.AccountProviderName or ""
        end,
        shouldShowGameDetailsShareButton = function() -- Line: 10; upvalues: isSubjectToDesktopPolicies (upval), a1 (val)
            if isSubjectToDesktopPolicies() then
                return false
            end

            return a1.GameDetailsShareButton or false
        end,
        shouldShowCatalogShareButton = function() -- Line: 17; upvalues: isSubjectToDesktopPolicies (upval), a1 (val)
            if isSubjectToDesktopPolicies() then
                return false
            end

            return a1.CatalogShareButton or false
        end,
        shouldShareToAccountProvider = function() -- Line: 24; upvalues: a1 (val)
            return a1.ShareToAccountProvider or false
        end,
        shouldInviteFromAccountProvider = function() -- Line: 27; upvalues: a1 (val)
            return a1.InviteFromAccountProvider or false
        end,
        getShareToAccountProviderTimeout = function() -- Line: 30; upvalues: a1 (val)
            return a1.ShareToAccountProviderTimeout or 5
        end,
    }
end