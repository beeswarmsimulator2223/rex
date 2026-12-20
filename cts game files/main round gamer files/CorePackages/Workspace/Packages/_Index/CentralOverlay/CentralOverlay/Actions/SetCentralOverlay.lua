-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CentralOverlay.CentralOverlay.Actions.SetCentralOverlay
-- Decompile time: 0.44 ms

return require((script:FindFirstAncestor("CentralOverlay")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 5
        return {overlayType = a1, arguments = a2, configs = a3}
    end
)