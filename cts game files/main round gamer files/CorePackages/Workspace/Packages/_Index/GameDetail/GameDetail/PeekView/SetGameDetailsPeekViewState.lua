-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.PeekView.SetGameDetailsPeekViewState
-- Decompile time: 0.43 ms

return require((script:FindFirstAncestor("GameDetail")).Parent.Rodux).makeActionCreator(
    "SetGameDetailsPeekViewState",
    function(a1) -- Line: 5
        return {viewState = a1}
    end
)