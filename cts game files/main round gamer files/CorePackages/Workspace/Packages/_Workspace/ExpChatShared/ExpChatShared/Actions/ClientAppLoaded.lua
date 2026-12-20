-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Actions.ClientAppLoaded
-- Decompile time: 1.11 ms

return require((script:FindFirstAncestor("ExpChatShared")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 13
        return {
            team = a1.team,
            isChatCoreGuiEnabled = if a1.isChatCoreGuiEnabled ~= nil then a1.isChatCoreGuiEnabled else true,
            isTouchEnabled = a1.isTouchEnabled,
            isGamepadEnabled = a1.isGamepadEnabled,
        }
    end
)