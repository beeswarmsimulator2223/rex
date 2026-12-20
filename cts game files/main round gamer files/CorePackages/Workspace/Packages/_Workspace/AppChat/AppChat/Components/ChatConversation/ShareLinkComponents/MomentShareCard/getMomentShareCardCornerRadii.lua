-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.getMomentShareCardCornerRadii
-- Decompile time: 0.63 ms

local getCornerRadii = require(script.Parent.Parent.getCornerRadii)
return function(a1, a2, a3)
    -- Line: 4
    -- upvalues: getCornerRadii (val)
    -- types: a1: boolean?, a2: boolean?, a3: number
    return getCornerRadii(
        {topLeft = not (not a1 and a2), topRight = not (not a1 and not a2)},
        a3
    )
end