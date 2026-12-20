-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Hooks.useContinueAction
-- Decompile time: 1.97 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local WorkshopWindowContext = require(AvatarWorkshop.Contexts.WorkshopWindowContext)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)

return function()
    -- Line: 19
    -- upvalues: React (val), WorkshopWindowContext (val), useSignalState (val), getAvatarStateStore (val)
    -- upvalues: getUiStateStore (val)
    local onClose = React.useContext(WorkshopWindowContext).onClose
    local u7 = useSignalState(getAvatarStateStore)
    local u10 = useSignalState(getUiStateStore)

    return React.useCallback(
        function() -- Line: 24; upvalues: u7 (val), u10 (val), onClose (val)
            if not u7.getHasChanges(false) and not u7.getHasPendingAvatar(false) then
                onClose()
                return
            end

            u10.setIsRespawnDialogOpen(true)
        end,
        {u7, u10, onClose}
    )
end