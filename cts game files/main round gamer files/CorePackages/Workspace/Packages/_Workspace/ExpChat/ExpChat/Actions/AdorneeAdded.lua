-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.AdorneeAdded
-- Decompile time: 0.67 ms

return require((script:FindFirstAncestor("ExpChat")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 12; types: a2: userdata, a3: userdata
        return {userId = tostring(a1), character = a2, humanoid = a3}
    end
)