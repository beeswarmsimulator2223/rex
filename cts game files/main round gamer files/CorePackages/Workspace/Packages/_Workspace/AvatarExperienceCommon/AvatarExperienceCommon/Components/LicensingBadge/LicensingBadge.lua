-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.LicensingBadge.LicensingBadge
-- Decompile time: 5.66 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useEarlyIsFocused = require(Parent.Navigation).useEarlyIsFocused
local AXTooltip = require(Parent.AvatarExperienceUIKit).AXTooltipComponents.AXTooltip
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXMarketplaceLicensingItemDetails = AvatarExperienceFlags.FFlagAXMarketplaceLicensingItemDetails
local FFlagAXMarketplaceLicensingItemCards = AvatarExperienceFlags.FFlagAXMarketplaceLicensingItemCards
local ItemLicenseType = require(Parent.AvatarExperienceModel).Enums.ItemLicenseType
local BadgeVariant = Foundation.Enums.BadgeVariant
local BadgeSize = Foundation.Enums.BadgeSize
local BadgeShape = Foundation.Enums.BadgeShape
local u44 = {}
u44[ItemLicenseType.FirstParty] = {
    label = "Feature.Catalog.Label.LicensingOfficial",
    info = "Feature.Catalog.Label.LicensingOfficialInfo",
    passiveVariant = BadgeVariant.Contrast,
}
u44[ItemLicenseType.ThirdParty] = {
    label = "Feature.Catalog.Label.LicensingLicensed",
    info = "Feature.Catalog.Label.LicensingLicensedInfo",
    passiveVariant = BadgeVariant.OverMedia,
}

local function PassiveLicensingBadge(a1)
    -- Line: 74
    -- upvalues: useLocalization (val), React (val), Foundation (val), BadgeSize (val)
    local v1 = useLocalization({label = a1.config.label})
    local createElement = React.createElement
    local Badge = Foundation.Badge
    local v2 = {testId = "LicensingBadge", text = v1.label, variant = a1.config.passiveVariant}
    local passiveSize = a1.passiveSize or BadgeSize.Small
    v2.size = passiveSize
    v2.LayoutOrder = a1.LayoutOrder
    v2.onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged

    return createElement(Badge, v2)
end

local function InteractiveLicensingBadge(a1)
    -- Line: 89
    -- upvalues: useTokens (val), React (val), useLocalization (val), FFlagAXMarketplaceLicensingItemDetails (val)
    -- upvalues: useEarlyIsFocused (val), Foundation (val), BadgeVariant (val), BadgeSize (val), BadgeShape (val)
    -- upvalues: AXTooltip (val)
    local v1 = useTokens()
    local v2, u7 = React.useState(false)
    local v3 = useLocalization({label = a1.config.label, info = a1.config.info})
    local v4 = React.useCallback(
        function() -- Line: 98; upvalues: u7 (val)
            u7(function(a1) -- Line: 99
                return not a1
            end)
        end,
        {}
    )
    local u24 = React.useCallback(
        function() -- Line: 104; upvalues: u7 (val)
            u7(false)
        end,
        {}
    )
    local v5 = {u24}

    React.useImperativeHandle(
        a1.dismissTooltipRef,
        function() -- Line: 108; upvalues: u24 (val)
            return u24
        end,
        v5
    )

    if FFlagAXMarketplaceLicensingItemDetails then
        local u34 = useEarlyIsFocused()
        v5 = {u34, u24}

        React.useEffect(
            function() -- Line: 117; upvalues: u34 (val), u24 (val)
                if not u34 then
                    u24()
                end
            end,
            v5
        )
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "auto-xy",
            testId = "LicensingBadge",
            LayoutOrder = a1.LayoutOrder,
            onActivated = v4,
            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
        },
        {
            Badge = React.createElement(
                Foundation.Badge,
                {
                    text = v3.label,
                    variant = BadgeVariant.Standard,
                    size = BadgeSize.Small,
                    shape = BadgeShape.Box,
                }
            ),
            Tooltip = React.createElement(
                AXTooltip,
                {
                    isOpen = v2,
                    popoverSide = a1.popoverSide or "Bottom",
                    tooltipText = v3.info,
                    maxWidth = v1.Size.Size_1200 * 3,
                    onTooltipActivated = u24,
                }
            ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 147
    -- upvalues: u44 (val), FFlagAXMarketplaceLicensingItemCards (val), React (val), PassiveLicensingBadge (val)
    -- upvalues: InteractiveLicensingBadge (val)
    -- types: a1: table
    local v1 = table.clone(a1)
    v1.config = u44[a1.itemLicensingInfo.licenseType]

    if FFlagAXMarketplaceLicensingItemCards and a1.isInteractive == false then
        return (React.createElement(PassiveLicensingBadge, v1))
    end

    return (React.createElement(InteractiveLicensingBadge, v1))
end)