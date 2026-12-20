-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Hooks.useNotificationCount
-- Decompile time: 2.25 ms

local Parent = script:FindFirstAncestor("InExperienceSideSheet").Parent
require(Parent.Chrome)

local React = require(Parent.React)

return function(a1) -- Line: 12; upvalues: React (val)
    local v1, u8 = React.useState(not a1:isEmpty())
    local v2, u17 = React.useBinding(a1:get().value or 0)
    local v3 = {a1}

    React.useEffect(
        function() -- Line: 16; upvalues: a1 (val), u8 (val), u17 (val)
            a1:connect(function(a1_2) -- Line: 17; upvalues: a1 (upval), u8 (upval), u17 (upval)
                if a1:isEmpty() then
                    u8(false)
                    return
                end

                u17((math.min(a1_2.value, 99)))
                u8(true)
            end)
        end,
        v3
    )

    return v1, v2
end