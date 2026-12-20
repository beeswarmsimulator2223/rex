-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useAssetFetchStatus
-- Decompile time: 1.63 ms

local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local ContentProvider = game:GetService("ContentProvider")
local React = require(Parent.React)

return function(a1) -- Line: 8; upvalues: React (val), ContentProvider (val); types: a1: string?
    local v1, u5 = React.useState(Enum.AssetFetchStatus.None)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 11; upvalues: u5 (val), a1 (val), ContentProvider (upval)
            u5(Enum.AssetFetchStatus.None)

            if a1 and a1 ~= "" then
                local u13 = (ContentProvider:GetAssetFetchStatusChangedSignal(a1)):Connect(function(a1)
                    -- Line: 18
                    -- upvalues: u5 (upval)
                    u5(a1)
                end)
                local AssetFetchStatus = ContentProvider:GetAssetFetchStatus(a1)

                u5(AssetFetchStatus)

                return function() -- Line: 25; upvalues: u13 (val)
                    u13:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end