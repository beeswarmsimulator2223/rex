-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ExpChatEventReceiver
-- Decompile time: 1.12 ms

local Chat = game:GetService("Chat")
local Parent = script:FindFirstAncestor("ExpChat").Parent
local React = require(Parent.React)
local SocialUpsellEventReceiver = (require(Parent.SocialUpsell)).SocialUpsellEventReceiver

return function() -- Line: 10; upvalues: React (val), Chat (val), SocialUpsellEventReceiver (val)
    return React.createElement(
        SocialUpsellEventReceiver,
        {
            onAgeVerifiedChange = React.useCallback(
                function() -- Line: 11; upvalues: Chat (upval)
                    if game:GetEngineFeature("ChatReconcileAccess") then
                        Chat:ReconcileCommunicationAccess()
                    end
                end,
                {}
            ),
        }
    )
end