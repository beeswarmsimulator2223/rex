-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Party.PartyIcon
-- Decompile time: 3.84 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local Flags = require(Chrome.ChromeShared.Flags)
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local useMappedSignal = require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
local usePartyIcon = require(Chrome.Integrations.Party.usePartyIcon)
local MappedSignal = ChromeUtils.MappedSignal
local useTokens = Foundation.Hooks.useTokens
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local SubMenuContext = require(Chrome.ChromeShared.Unibar.SubMenuContext)
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local FFlagTokenizeUnibarConstantsWithStyleProvider = Flags.FFlagTokenizeUnibarConstantsWithStyleProvider

return function()
    -- Line: 26
    -- upvalues: useTokens (val), FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val)
    -- upvalues: Constants (val), MappedSignal (val), InExperienceAppChatModal (val), useMappedSignal (val)
    -- upvalues: usePartyIcon (val), React (val), SubMenuContext (val), Foundation (val)
    local ICON_SIZE, None
    local v1 = useTokens()
    local v2 = usePartyIcon(
        if not FFlagTokenizeUnibarConstantsWithStyleProvider then Constants.ICON_SIZE else UnibarStyle.use().ICON_SIZE,
        24,
        if not (useMappedSignal(
            (MappedSignal.new(
                InExperienceAppChatModal.default.visibilitySignal.Event,
                function(a1) -- Line: 37; upvalues: InExperienceAppChatModal (upval)
                    return InExperienceAppChatModal:getVisible()
                end
            ))
        )) then
            "icons/menu/2-person-with-bubble"
        else
            "icons/menu/2-person-with-bubble-on"
    )
    local u37 = React.useContext(SubMenuContext)

    local function getTransparency(a1) -- Line: 45; upvalues: u37 (val); types: a1: number
        if u37 then
            return (u37:map(function(a1_2) -- Line: 47; upvalues: a1 (val)
                return a1 + (1 - a1) * (1 - a1_2)
            end))
        end

        return a1
    end

    local createElement = React.createElement
    local View = Foundation.View
    local v3 = {Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE)}
    local v4 = {}
    local createElement_2 = React.createElement
    local Image = Foundation.Image
    local v5 = {
        tag = "anchor-center-center position-center-center radius-circle",
        Size = v2.size:map(function(a1) -- Line: 57
            return UDim2.fromOffset(a1, a1)
        end),
    }

    if not v2.image.backgroundColor then
        None = v1.Color.None
    else
        local v6
        None = {Color3 = v2.image.backgroundColor}

        if not u37 then
            v6 = 0
        else
            local u67 = 0
            v6 = u37:map(function(a1) -- Line: 47; upvalues: u67 (val)
                return u67 + (1 - u67) * (1 - a1)
            end)
        end

        None.Transparency = v6
    end

    v5.backgroundStyle = None
    v5.Image = v2.image.thumbnail
    local v7 = {Color3 = v1.Color.Content.Emphasis.Color3}
    local Transparency = v1.Color.Content.Emphasis.Transparency
    v7.Transparency = if not u37 then
        Transparency
    else
        u37:map(function(a1) -- Line: 47; upvalues: Transparency (val)
            return Transparency + (1 - Transparency) * (1 - a1)
        end)
    v5.imageStyle = v7
    v4.Icon = createElement_2(Image, v5)
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    v5 = {
        tag = "anchor-top-right radius-circle size-200 stroke-thicker",
        ZIndex = 2,
        Position = UDim2.new(1, -v1.Stroke.Thicker, 0, v1.Stroke.Thicker),
    }
    v7 = {Color3 = v1.Color.System.Success.Color3}
    local Transparency_2 = v1.Color.System.Success.Transparency
    v7.Transparency = if not u37 then
        Transparency_2
    else
        u37:map(function(a1) -- Line: 47; upvalues: Transparency_2 (val)
            return Transparency_2 + (1 - Transparency_2) * (1 - a1)
        end)
    v5.backgroundStyle = v7
    v7 = {Color = v1.Color.Surface.Surface_0.Color3}
    local Transparency_3 = v1.Color.Surface.Surface_0.Transparency
    v7.Transparency = if not u37 then
        Transparency_3
    else
        u37:map(function(a1) -- Line: 47; upvalues: Transparency_3 (val)
            return Transparency_3 + (1 - Transparency_3) * (1 - a1)
        end)
    v7.Thickness = v1.Stroke.Thicker
    v5.stroke = v7
    v4.Badge = createElement_3(View_2, v5)

    return createElement(View, v3, v4)
end