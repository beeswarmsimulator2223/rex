-- Script path: game:GetService("CorePackages").Packages._Index.RoduxShareLinks.RoduxShareLinks.Actions.SetShareInviteLink
-- Decompile time: 0.36 ms

return require((script:FindFirstAncestor("RoduxShareLinks")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; types: a1: string
        return {shareInviteLink = a1}
    end
)