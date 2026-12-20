-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialContextToasts.SocialContextToasts.SocialContextToastEvents
-- Decompile time: 1.21 ms

local Parent = script:FindFirstAncestor("SocialContextToasts").Parent
local t = require(Parent.t)
local mutedError = require(Parent.Loggers).mutedError
local u20 = t.strictInterface({
    toastType = t.string,
    friendId = t.string,
    universeId = t.string,
    placeId = t.string,
    actionType = t.string,
})

return function(a1, a2) -- Line: 15; upvalues: u20 (val), mutedError (val)
    local v1, v2 = u20(a2)

    if not v1 then
        mutedError(v2)
    end

    a1:sendEventDeferred("SocialContextToast", "socialContextToastEvent", a2)
end