-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.Hooks.useServiceProperty
-- Decompile time: 1.69 ms

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local React = require(Parent.React)

require(InExperienceCloudPlay.getCloudClientService)

return function(a1, a2) -- Line: 10; upvalues: React (val); types: a2: string
    local v1, u9 = React.useState(if not a1 then nil else a1[a2])
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 13; upvalues: a1 (val), a2 (val), u9 (val)
            if not a1 then
                return nil
            end

            local u10 = (a1:GetPropertyChangedSignal(a2)):Connect(function()
                -- Line: 17
                -- upvalues: u9 (upval), a1 (upval), a2 (upval)
                u9(a1[a2])
            end)

            return function() -- Line: 20; upvalues: u10 (val)
                u10:Disconnect()
            end
        end,
        v2
    )

    return v1
end