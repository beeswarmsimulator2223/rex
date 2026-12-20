-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteContentWrapper
-- Decompile time: 1.80 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Components = GameInvite.Components
local Context = GameInvite.Context
local Parent = GameInvite.Parent
local React = require(Parent.React)
local GameInviteContextProvider = require(Context.GameInviteContextProvider)
local GameInviteContent = require(Components.GameInviteContent)

require(GameInvite.gameInviteModalType)

return function(a1)
    -- Line: 22
    -- upvalues: React (val), GameInviteContextProvider (val), GameInviteContent (val)
    -- types: a1: table
    return React.createElement(
        GameInviteContextProvider,
        {
            options = a1.options,
            serverType = a1.serverType,
            gameDetails = a1.gameDetails,
            isLoadingCustomParams = a1.isLoading,
            isCoreScript = a1.isCoreScript,
        },
        {
            GameInviteContent = React.createElement(
                GameInviteContent,
                {
                    isLoadingCustomParams = a1.isLoading,
                    disableSelectionParentManagement = a1.disableSelectionParentManagement,
                    hideCloseButton = a1.hideCloseButton,
                }
            ),
        }
    )
end