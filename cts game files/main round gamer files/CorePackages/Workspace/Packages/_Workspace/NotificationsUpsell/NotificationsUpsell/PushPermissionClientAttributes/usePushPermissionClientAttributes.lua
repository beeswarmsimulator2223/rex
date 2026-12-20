-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.PushPermissionClientAttributes.usePushPermissionClientAttributes
-- Decompile time: 1.75 ms

local Parent = (script:FindFirstAncestor("NotificationsUpsell")).Parent
local React = require(Parent.React)
local buildPushPermissionClientAttributes = require(script.Parent.buildPushPermissionClientAttributes)

return function() -- Line: 11; upvalues: React (val), buildPushPermissionClientAttributes (val)
    local v1, u4 = React.useState(nil)
    React.useEffect(
        function() -- Line: 14; upvalues: buildPushPermissionClientAttributes (upval), u4 (val)
            local u0 = true
            ;(buildPushPermissionClientAttributes.build()):andThen(function(a1)
                -- Line: 16
                -- upvalues: u0 (ref), u4 (upval)
                -- types: a1: table
                if u0 then
                    u4(a1)
                end
            end)

            return function() -- Line: 22; upvalues: u0 (ref)
                u0 = false
            end
        end,
        {}
    )

    return v1
end