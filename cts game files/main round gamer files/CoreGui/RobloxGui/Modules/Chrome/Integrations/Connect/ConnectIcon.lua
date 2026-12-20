-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Connect.ConnectIcon
-- Decompile time: 7.77 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local useMappedSignal = require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
local MappedSignal = ChromeUtils.MappedSignal
local useTokens = Foundation.Hooks.useTokens
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local SubMenuContext = require(Chrome.ChromeShared.Unibar.SubMenuContext)
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local getAppChatNavbarItemConfig = require(CorePackages.Workspace.Packages.AppChat.getAppChatNavbarItemConfig)
local FFlagTokenizeUnibarConstantsWithStyleProvider = (require(Chrome.ChromeShared.Flags)).FFlagTokenizeUnibarConstantsWithStyleProvider
local FFlagEnableChatIconUnibarDropdownFixEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableChatIconUnibarDropdownFixEnabled
local u77 = getAppChatNavbarItemConfig()
local u78 = {integrationId = "", shouldShowCustomBadge = true, isSquadIndicatorEnabled = false}

return function(a1)
    -- Line: 41
    -- upvalues: Cryo (val), u78 (val), useTokens (val), FFlagTokenizeUnibarConstantsWithStyleProvider (val)
    -- upvalues: UnibarStyle (val), Constants (val), React (val), InExperienceAppChatModal (val), MappedSignal (val)
    -- upvalues: useMappedSignal (val), SubMenuContext (val), FFlagEnableChatIconUnibarDropdownFixEnabled (val)
    -- upvalues: Foundation (val), u77 (val)
    -- types: a1: table
    local v1, v2
    local u6 = Cryo.Dictionary.union(u78, a1)
    local u8 = useTokens()
    local ICON_SIZE = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        Constants.ICON_SIZE
    else
        UnibarStyle.use().ICON_SIZE
    local v3, u25 = React.useState(InExperienceAppChatModal.default.unreadCount)

    if not u6.shouldShowCustomBadge then
        v3 = 0
    else
        local v4 = {u25}
        React.useEffect(
            function() -- Line: 56; upvalues: InExperienceAppChatModal (upval), u25 (val)
                local u7 = InExperienceAppChatModal.default.unreadCountSignal.Event:Connect(function(a1)
                    -- Line: 57
                    -- upvalues: u25 (upval)
                    u25(a1)
                end)
                return function() -- Line: 60; upvalues: u7 (val)
                    u7:Disconnect()
                end
            end,
            v4
        )
    end

    local v5 = nil
    local u48 = nil
    local Success = nil

    if u6.isSquadIndicatorEnabled then
        local v6
        v1, v6 = React.useState(InExperienceAppChatModal.default.currentSquadId)
        v5 = v1
        u48 = v6
    end

    local useEffect_2 = React.useEffect
    local v7 = {u6.isSquadIndicatorEnabled, u48}

    useEffect_2(
        function() -- Line: 73; upvalues: u6 (val), InExperienceAppChatModal (upval), u48 (ref)
            if not u6.isSquadIndicatorEnabled then
                return function() -- Line: 84
                end
            end

            local u9 = InExperienceAppChatModal.default.currentSquadIdSignal.Event:Connect(function(a1)
                -- Line: 76
                -- upvalues: u48 (upval)
                u48(a1)
            end)

            return function() -- Line: 80; upvalues: u9 (val)
                u9:Disconnect()
            end
        end,
        v7
    )

    if u6.isSquadIndicatorEnabled then
        if v5 ~= "" then
            Success = u8.Color.System.Success
        elseif v3 > 0 then
            Success = u8.Color.System.Contrast
        end
    end

    v1 = if not u6.isSquadIndicatorEnabled then v3 > 0 else Success
    v7 = useMappedSignal(
        (MappedSignal.new(
            InExperienceAppChatModal.default.visibilitySignal.Event,
            function(a1) -- Line: 97; upvalues: InExperienceAppChatModal (upval)
                return InExperienceAppChatModal:getVisible()
            end
        ))
    )
    local u95 = React.useContext(SubMenuContext)

    local function getTransparency(a1) -- Line: 104; upvalues: u95 (val); types: a1: number
        if u95 then
            return (u95:map(function(a1_2) -- Line: 106; upvalues: a1 (val)
                return a1 + (1 - a1) * (1 - a1_2)
            end))
        end

        return a1
    end

    local Default_2 = nil

    if FFlagEnableChatIconUnibarDropdownFixEnabled then
        local Transparency = u8.Color.Content.Default.Transparency
        Default_2 = if not u95 then
            u8.Color.Content.Default
        else
            u95:map(function(a1) -- Line: 116; upvalues: u8 (val), Transparency (val)
                return {
                    Color3 = u8.Color.Content.Default.Color3,
                    Transparency = Transparency + (1 - Transparency) * (1 - a1),
                }
            end)
    end

    local createElement = React.createElement
    local View = Foundation.View
    local v8 = {Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE)}
    local v9 = {}
    local createElement_2 = React.createElement
    local Icon = Foundation.Icon
    local v10 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        name = u77.icon,
    }
    local Filled = if not v7 then
        Foundation.Enums.IconVariant.Regular
    else
        Foundation.Enums.IconVariant.Filled
    v10.variant = Filled
    v10.style = if not FFlagEnableChatIconUnibarDropdownFixEnabled then nil else Default_2
    v9.Icon = createElement_2(Icon, v10)

    if not v1 then
        v2 = nil
    else
        local v11
        local createElement_3 = React.createElement
        local View_2 = Foundation.View
        v10 = {
            ZIndex = 2,
            Position = UDim2.new(1, -u8.Stroke.Thicker, 0, u8.Stroke.Thicker),
        }

        if not u6.isSquadIndicatorEnabled then
            v11 = {Color3 = u8.Color.System.Contrast.Color3}
            local Transparency_3 = u8.Color.System.Contrast.Transparency
            v11.Transparency = if not u95 then
                Transparency_3
            else
                u95:map(function(a1) -- Line: 106; upvalues: Transparency_3 (val)
                    return Transparency_3 + (1 - Transparency_3) * (1 - a1)
                end)
        else
            v11 = {Color3 = Success.Color3}
            local Transparency_2 = Success.Transparency
            v11.Transparency = if not u95 then
                Transparency_2
            else
                u95:map(function(a1) -- Line: 106; upvalues: Transparency_2 (val)
                    return Transparency_2 + (1 - Transparency_2) * (1 - a1)
                end)
        end

        v10.backgroundStyle = v11
        v11 = {Color = u8.Color.Surface.Surface_0.Color3}
        local Transparency_4 = u8.Color.Surface.Surface_0.Transparency
        v11.Transparency = if not u95 then
            Transparency_4
        else
            u95:map(function(a1) -- Line: 106; upvalues: Transparency_4 (val)
                return Transparency_4 + (1 - Transparency_4) * (1 - a1)
            end)
        v11.Thickness = u8.Stroke.Thicker
        v10.stroke = v11
        v10.tag = {
            ["anchor-top-right radius-circle size-200"] = true,
            ["stroke-thicker"] = not FFlagEnableChatIconUnibarDropdownFixEnabled,
        }
        v2 = createElement_3(View_2, v10)
    end

    v9.Badge = v2

    return (createElement(View, v8, v9))
end