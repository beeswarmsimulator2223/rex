-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.WorkshopToastHost.WorkshopToastHost
-- Decompile time: 2.63 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local WorkshopToast = require(AvatarWorkshop.Components.WorkshopToast.WorkshopToast)
local getToastStore = require(AvatarWorkshop.Stores.Getters.getToastStore)

return function() -- Line: 14; upvalues: useSignalState (val), getToastStore (val), React (val), WorkshopToast (val)
    local u2 = useSignalState(getToastStore)
    local v1 = useSignalState(u2.getToast)
    local u8 = useSignalState(u2.getToastId)
    local expire = u2.expire
    local v2 = {expire, u8}
    local v3 = React.useCallback(
        function() -- Line: 20; upvalues: u8 (val), expire (val)
            if u8 then
                expire(u8)
            end
        end,
        v2
    )
    local v4 = {u2}

    React.useEffect(
        function() -- Line: 28; upvalues: u2 (val)
            return function() -- Line: 29; upvalues: u2 (upval)
                local v1 = u2.getToastId(false)

                if v1 then
                    u2.expire(v1)
                end
            end
        end,
        v4
    )

    if v1 ~= nil and u8 ~= nil then
        return React.createElement(
            WorkshopToast,
            {
                key = u8,
                title = v1.title,
                actions = v1.actions,
                onDismiss = v3,
                testId = v1.testId,
            }
        )
    end

    return nil
end