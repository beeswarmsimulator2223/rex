-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.About.Sections.AboutBadges
-- Decompile time: 8.05 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local DataHydration = require(Parent.DataHydration)
local Signals = require(Parent.Signals)
local useSignalState = require(Parent.SignalsReact).useSignalState
local UserProfiles = require(Parent.UserProfiles)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local FFlagEnableBlackbirdCheck = (require(Parent.SharedFlags)).FFlagEnableBlackbirdCheck
local useIsRobloxSubscriber = UserProfiles.Hooks.useIsRobloxSubscriber
local useLocalization = Localization.Hooks.useLocalization
local TrustedConnectionsStore = DataHydration.TrustedConnections.TrustedConnectionsStore
local View = Foundation.View
local Badge = Foundation.Badge
local BadgeVariant = Foundation.Enums.BadgeVariant
local BadgeSize = Foundation.Enums.BadgeSize
local BadgeShape = Foundation.Enums.BadgeShape
local IconVariant = Foundation.Enums.IconVariant
local IconPosition = Foundation.Enums.IconPosition
local IconName = Foundation.Enums.IconName
local u56 = {}
local v1 = {key = "trusted", testIdSuffix = "trusted", icon = IconName.CircleStar}
local v2 = {key = "verified", testIdSuffix = "verified", icon = IconName.VerifiedMono}
local v3 = {key = "robloxPlus", testIdSuffix = "roblox-plus", icon = IconName.RobloxPlus}
local v4 = {key = "robloxAdmin", testIdSuffix = "roblox-admin", icon = IconName.Tilt}
u56[1] = v1
u56[2] = v2
u56[3] = v3
u56[4] = v4

return function(a1)
    -- Line: 47
    -- upvalues: useLocalization (val), TextKeys (val), React (val), TrustedConnectionsStore (val), Signals (val)
    -- upvalues: useSignalState (val), FFlagEnableBlackbirdCheck (val), useIsRobloxSubscriber (val), u56 (val)
    -- upvalues: Badge (val), IconVariant (val), IconPosition (val), BadgeVariant (val), BadgeSize (val)
    -- upvalues: BadgeShape (val), View (val)
    -- types: a1: table
    local v1 = useLocalization({
        trusted = TextKeys.InsigniaTrusted,
        verified = TextKeys.InsigniaVerified,
        robloxPlus = TextKeys.InsigniaPlus,
        robloxAdmin = TextKeys.InsigniaRobloxAdmin,
    })
    local useMemo = React.useMemo
    local v2 = {a1.userId}
    local v3 = useSignalState(
        (useMemo(
            function() -- Line: 56; upvalues: TrustedConnectionsStore (upval), Signals (upval), a1 (val)
                local u2 = TrustedConnectionsStore.get()
                return Signals.createComputed(function(a1_2) -- Line: 58; upvalues: a1 (upval), u2 (val)
                    if a1.userId ~= "" then
                        return (u2.getIsTrustedConnection(a1.userId).data(a1_2))
                    end

                    return nil
                end)
            end,
            v2
        ))
    )
    v2 = if not FFlagEnableBlackbirdCheck then nil else useIsRobloxSubscriber(a1.userId)
    local v4 = {
        trusted = v3 == true,
        verified = a1.isVerified == true,
        robloxPlus = v2 == true,
        robloxAdmin = a1.isRobloxAdmin == true,
    }
    local v5 = a1.testId or "--about-badges"
    local v6 = {}

    for i, j in u56 do
        if v4[j.key] then
            v6[j.key] = (React.createElement(
                Badge,
                {
                    LayoutOrder = i,
                    text = v1[j.key],
                    icon = {
                        name = j.icon,
                        variant = IconVariant.Regular,
                        position = IconPosition.Left,
                    },
                    variant = BadgeVariant.Standard,
                    size = BadgeSize.Small,
                    shape = BadgeShape.Pill,
                    testId = ("%*--%*"):format(v5, j.testIdSuffix),
                }
            ))
        end
    end

    if next(v6) == nil then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = "row wrap gap-small size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            testId = v5,
        },
        v6
    )
end