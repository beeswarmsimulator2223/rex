-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Hooks.useJoinCardSurface
-- Decompile time: 2.98 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local Responsive = require(Parent.Responsive)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useDeviceType = require(Parent.RobloxAppHooks).useDeviceType
local SharedFlags = require(Parent.SharedFlags)
local FFlagSocialCarouselUseConsolePolicyForCta = SharedFlags.FFlagSocialCarouselUseConsolePolicyForCta
local FFlagMobileGameJoinCardGamepadSupport = SharedFlags.FFlagMobileGameJoinCardGamepadSupport
local FFlagDesktopGameJoinCardGamepadSupport = SharedFlags.FFlagDesktopGameJoinCardGamepadSupport
local FFlagConsoleOpenMobileGameJoinCard = SharedFlags.FFlagConsoleOpenMobileGameJoinCard
local FFlagConsoleOpenGameJoinCard = SharedFlags.FFlagConsoleOpenGameJoinCard
local DeviceType = RobloxAppEnums.DeviceType
local JoinCardSurface = require(GameJoinCard.Enums.JoinCardSurface)

local function resolveJoinCardSurface(a1)
    -- Line: 41
    -- upvalues: Responsive (val), FFlagSocialCarouselUseConsolePolicyForCta (val)
    -- upvalues: FFlagMobileGameJoinCardGamepadSupport (val), FFlagDesktopGameJoinCardGamepadSupport (val)
    -- upvalues: DeviceType (val), FFlagConsoleOpenMobileGameJoinCard (val), JoinCardSurface (val)
    -- upvalues: FFlagConsoleOpenGameJoinCard (val)
    -- types: a1: table
    local v1 = a1.preferredInput == Responsive.Input.Directional
    local deviceType = a1.deviceType
    local useConsoleGameJoinCard = v1

    if FFlagSocialCarouselUseConsolePolicyForCta or FFlagMobileGameJoinCardGamepadSupport then
        useConsoleGameJoinCard = a1.useConsoleGameJoinCard
    end

    if FFlagDesktopGameJoinCardGamepadSupport and deviceType == DeviceType.Desktop then
        useConsoleGameJoinCard = false
    end

    local v2 = true

    if deviceType ~= DeviceType.Phone then
        v2 = deviceType == DeviceType.Tablet
    end

    local v3 = FFlagMobileGameJoinCardGamepadSupport and v2
        or a1.preferredInput == Responsive.Input.Touch
        or FFlagConsoleOpenMobileGameJoinCard and useConsoleGameJoinCard
    local DesktopPopover = JoinCardSurface.DesktopPopover

    if not useConsoleGameJoinCard then
        if v3 then
            DesktopPopover = JoinCardSurface.MobileSheet
        end
    elseif not FFlagConsoleOpenMobileGameJoinCard then
        if not FFlagConsoleOpenGameJoinCard then
            DesktopPopover = JoinCardSurface.ConsoleMenu
        elseif v3 then
            DesktopPopover = JoinCardSurface.MobileSheet
        end
    elseif v3 then
        if v3 then
            DesktopPopover = JoinCardSurface.MobileSheet
        end
    elseif not FFlagConsoleOpenGameJoinCard then
        DesktopPopover = JoinCardSurface.ConsoleMenu
    elseif v3 then
        DesktopPopover = JoinCardSurface.MobileSheet
    end

    local v4 = if not FFlagDesktopGameJoinCardGamepadSupport then
        v1
    else
        v1 and deviceType ~= DeviceType.Desktop

    if FFlagConsoleOpenGameJoinCard then
        v4 = useConsoleGameJoinCard
    end

    return {
        surface = DesktopPopover,
        preferredInput = a1.preferredInput,
        isPhoneOrTablet = v2,
        isDirectionalInput = v1,
        isConsoleCard = v4,
    }
end

return {
    resolveJoinCardSurface = resolveJoinCardSurface,
    useJoinCardSurface = function()
        -- Line: 89
        -- upvalues: FFlagMobileGameJoinCardGamepadSupport (val), FFlagDesktopGameJoinCardGamepadSupport (val)
        -- upvalues: useDeviceType (val), Responsive (val), FFlagSocialCarouselUseConsolePolicyForCta (val)
        -- upvalues: useAppPolicy (val), resolveJoinCardSurface (val)
        return (resolveJoinCardSurface({
            deviceType = if FFlagMobileGameJoinCardGamepadSupport then
                useDeviceType()
            else
                if not FFlagDesktopGameJoinCardGamepadSupport then nil else useDeviceType(),
            preferredInput = Responsive.usePreferredInput(),
            useConsoleGameJoinCard = if FFlagSocialCarouselUseConsolePolicyForCta then
                useAppPolicy(function(a1) -- Line: 97
                    return a1.getUseConsoleGameJoinCard()
                end)
            else
                if not FFlagMobileGameJoinCardGamepadSupport then
                    false
                else
                    useAppPolicy(function(a1) -- Line: 97
                        return a1.getUseConsoleGameJoinCard()
                    end),
        }))
    end,
}