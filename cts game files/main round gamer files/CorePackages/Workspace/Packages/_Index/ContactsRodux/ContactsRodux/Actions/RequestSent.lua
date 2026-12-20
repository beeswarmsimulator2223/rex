-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsRodux.ContactsRodux.Actions.RequestSent
-- Decompile time: 0.50 ms

return (require(script.Parent.Parent.Parent.Rodux)).makeActionCreator(
    (require(script.Parent.ActionDomain)) .. script.Name,
    function(a1) -- Line: 6; types: a1: table
        return {payload = a1}
    end
)