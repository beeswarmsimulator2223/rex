-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Utils.getPersonButtonRowSelectionBehaviorLeft
-- Decompile time: 0.35 ms

return function(a1, a2) -- Line: 1; types: a1: boolean, a2: boolean
    if not a1 and not a2 then
        return Enum.SelectionBehavior.Stop
    end

    return Enum.SelectionBehavior.Escape
end