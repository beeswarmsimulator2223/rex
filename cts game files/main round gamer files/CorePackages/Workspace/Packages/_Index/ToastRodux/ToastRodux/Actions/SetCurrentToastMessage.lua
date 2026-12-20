-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ToastRodux.ToastRodux.Actions.SetCurrentToastMessage
-- Decompile time: 0.68 ms

return require((script:FindFirstAncestor("ToastRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        assert(type(a1) == "table", "SetCurrentToastMessage action expects toastMessage to be a table")
        return {toastMessage = a1}
    end
)