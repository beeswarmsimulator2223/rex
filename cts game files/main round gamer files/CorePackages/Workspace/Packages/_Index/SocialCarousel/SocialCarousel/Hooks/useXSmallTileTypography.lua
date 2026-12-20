-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useXSmallTileTypography
-- Decompile time: 1.57 ms

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local useTokens = Foundation.Hooks.useTokens

return function() -- Line: 18; upvalues: useTokens (val), RobloxAppHooks (val), RobloxAppEnums (val), React (val)
    local u1 = useTokens()
    local u9 = RobloxAppHooks.useDeviceType() == RobloxAppEnums.DeviceType.Phone

    return React.useMemo(
        function() -- Line: 22; upvalues: u9 (val), u1 (val)
            if not u9 then
                return nil
            end

            local FontSize_200 = u1.FontSize.FontSize_200
            local v1 = table.clone(u1.Typography.TitleSmall)
            v1.FontSize = FontSize_200
            local v2 = table.clone(u1.Typography.LabelSmall)
            v2.FontSize = FontSize_200

            return {title = v1, label = v2}
        end,
        {u1, u9}
    )
end