-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.Hooks.useAnimateFullscreen
-- Decompile time: 2.19 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)

return function(a1, a2, a3) -- Line: 7; upvalues: React (val), ReactOtter (val); types: a1: boolean, a2: function
    local v1 = a2 ~= nil
    local u8 = if not a1 then 1 else if not v1 then 1 else 0
    local u13, u14 = React.useState(u8)
    local v2, u19 = React.useState(false)
    local v3 = React.useCallback(
        function() -- Line: 17; upvalues: u19 (val)
            u19(false)
        end,
        {}
    )
    local v4, u30 = ReactOtter.useAnimatedBinding(u8, v3)
    local v5 = {u8, u13, a3}

    React.useEffect(
        function()
            -- Line: 23
            -- upvalues: u8 (val), u13 (val), u14 (val), u19 (val), u30 (val), ReactOtter (upval), a3 (val)
            if u8 == u13 then
                return nil
            end

            u14(u8)
            u19(true)
            u30(ReactOtter.spring(u8, a3))

            return nil
        end,
        v5
    )

    return if v2 then v1 else a1 and v1, v4
end