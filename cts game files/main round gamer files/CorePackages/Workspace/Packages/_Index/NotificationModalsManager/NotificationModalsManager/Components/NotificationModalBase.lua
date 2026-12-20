-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationModalsManager.NotificationModalsManager.Components.NotificationModalBase
-- Decompile time: 9.98 ms

local LocalizationService = game:GetService("LocalizationService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local ReactOtter = require(Parent.ReactOtter)
local useState = React.useState
local useEffect = React.useEffect
local useMemo = React.useMemo
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local StyleProviderWithDefaultTheme = require(Parent.Style).StyleProviderWithDefaultTheme
local SettingsShowSignal = require(Parent.CoreScriptsCommon).SettingsShowSignal
local GetFFlagManagerAddDisplayOrderAndBackgroundDismiss = require(script.Parent.Parent.Flags.GetFFlagManagerAddDisplayOrderAndBackgroundDismiss)
local GetFFlagEnablePushNotificationsUpsellModal = require(Parent.SharedFlags).GetFFlagEnablePushNotificationsUpsellModal
local GetFFlagNotificationModalSetMenuIsOpen = (require(Parent.SharedFlags)).GetFFlagNotificationModalSetMenuIsOpen
local u62 = {stiffness = 400, damping = 40, mass = 1}

return function(a1)
    -- Line: 46
    -- upvalues: useState (val), GuiService (val), useEffect (val), GetFFlagNotificationModalSetMenuIsOpen (val)
    -- upvalues: SettingsShowSignal (val), ReactOtter (val), UserInputService (val), useMemo (val), u62 (val)
    -- upvalues: React (val), GetFFlagManagerAddDisplayOrderAndBackgroundDismiss (val), ReactRoblox (val)
    -- upvalues: LocalizationProvider (val), GetFFlagEnablePushNotificationsUpsellModal (val), Localization (val)
    -- upvalues: LocalizationService (val), StyleProviderWithDefaultTheme (val)
    -- types: a1: table
    local u3, u4 = useState({})
    local u8, u9 = useState(GuiService.MenuIsOpen)

    useEffect(
        function()
            -- Line: 54
            -- upvalues: GetFFlagNotificationModalSetMenuIsOpen (upval), SettingsShowSignal (upval), a1 (val), u9 (val)
            -- upvalues: GuiService (upval)
            local u15 = if not GetFFlagNotificationModalSetMenuIsOpen() then
                GuiService.MenuOpened:Connect(function() -- Line: 68; upvalues: a1 (upval), u9 (upval)
                    if a1.CloseModal then
                        a1.CloseModal()
                    end

                    u9(true)
                end)
            else
                SettingsShowSignal:connect(function(a1_2)
                    -- Line: 57
                    -- upvalues: a1 (upval), u9 (upval)
                    -- types: a1_2: boolean
                    if not a1_2 then
                        u9(false)
                        return
                    end

                    if a1.CloseModal then
                        a1.CloseModal()
                    end

                    u9(true)
                end)
            local u24 = if not GetFFlagNotificationModalSetMenuIsOpen() then
                GuiService.MenuClosed:Connect(function() -- Line: 77; upvalues: u9 (upval)
                    u9(false)
                end)
            else
                nil

            return function()
                -- Line: 81
                -- upvalues: GetFFlagNotificationModalSetMenuIsOpen (upval), u15 (ref), u24 (val)
                if GetFFlagNotificationModalSetMenuIsOpen() then
                    u15:disconnect()
                    return
                end

                u15:Disconnect()

                if u24 ~= nil then
                    u24:Disconnect()
                end
            end
        end,
        {}
    )

    local v1, u19 = ReactOtter.useAnimatedBinding(
        0,
        function() -- Line: 93; upvalues: u3 (val), a1 (val), u4 (val)
            if u3 ~= a1 then
                u4(a1)
            end
        end
    )
    local v2 = {a1}

    useEffect(
        function() -- Line: 102; upvalues: a1 (val), u4 (val), UserInputService (upval)
            local u12 = nil

            if a1.ModalKey then
                u4(a1)

                u12 = UserInputService.InputBegan:Connect(function(a1_2)
                    -- Line: 112
                    -- upvalues: UserInputService (upval), a1 (upval)
                    if a1_2.KeyCode == Enum.KeyCode.Backspace then
                        if UserInputService:GetFocusedTextBox() == nil and a1.CloseModal then
                            a1.CloseModal()
                        end
                    elseif a1_2.KeyCode == Enum.KeyCode.ButtonB
                        and UserInputService:GetFocusedTextBox() == nil
                        and a1.CloseModal then
                        a1.CloseModal()
                    end
                end)
            end

            return function() -- Line: 123; upvalues: u12 (ref)
                if u12 then
                    u12:Disconnect()
                end
            end
        end,
        v2
    )

    v2 = {a1.ModalKey, u8}
    local u30 = useMemo(
        function() -- Line: 130; upvalues: a1 (val), u8 (val)
            if a1.ModalKey ~= nil and not u8 then
                return 1
            end

            return 0
        end,
        v2
    )
    local v3 = {u30}

    useEffect(
        function()
            -- Line: 134
            -- upvalues: u19 (val), ReactOtter (upval), u30 (val), u62 (upval)
            -- upvalues: GetFFlagNotificationModalSetMenuIsOpen (upval), a1 (val), GuiService (upval)
            u19(ReactOtter.spring(u30, u62))

            if GetFFlagNotificationModalSetMenuIsOpen() then
                if a1.Params and a1.Params.BlockNonCoreUserInput and u30 == 1 then
                    GuiService:SetMenuIsOpen(true, "NotificationModal")
                    return
                end

                GuiService:SetMenuIsOpen(false, "NotificationModal")
            end
        end,
        v3
    )

    local createElement = React.createElement
    v3 = {
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    v3.DisplayOrder = GetFFlagManagerAddDisplayOrderAndBackgroundDismiss()
        and u3.Params and u3.Params.DisplayOrder
        or 0
    v3.Enabled = v1:map(function(a1) -- Line: 152
        return a1 > 0
    end)
    local v4 = {
        Background = React.createElement(
            "Frame",
            {
                BorderSizePixel = 1,
                ZIndex = 0,
                BackgroundColor3 = Color3.new(0, 0, 0),
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = v1:map(function(a1) -- Line: 160; types: a1: number
                    return 1 - a1 * 0.5
                end),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v5 = {
        ZIndex = 1,
        Text = "",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Modal = true,
        Selectable = false,
        Position = v1:map(function(a1) -- Line: 173
            return UDim2.new(0, 0, 1 - a1, 0)
        end),
    }

    v5[ReactRoblox.Event.Activated] = function()
        -- Line: 178
        -- upvalues: GetFFlagManagerAddDisplayOrderAndBackgroundDismiss (upval), u3 (val), a1 (val)
        local Params = if not GetFFlagManagerAddDisplayOrderAndBackgroundDismiss() then
            nil
        else
            u3.Params and u3.Params.DisableBackgroundDismiss

        if a1.CloseModal and not Params then
            a1.CloseModal()
        end
    end

    local v6 = {}
    local createElement_4 = React.createElement
    local v7 = {}
    local Localization_2 = GetFFlagEnablePushNotificationsUpsellModal()
        and u3.Params and u3.Params.Localization
        or Localization.new(LocalizationService.RobloxLocaleId)
    v7.localization = Localization_2
    v6.LocalizationProvider = createElement_4(
        LocalizationProvider,
        v7,
        {
            StyleProvider = React.createElement(
                StyleProviderWithDefaultTheme,
                {},
                {
                    ModalComponent = if not u3.Component then
                        nil
                    else
                        React.createElement(
                            u3.Component,
                            u3.Params and u3.Params.Props or {}
                        ),
                }
            ),
        }
    )
    v4.Container = createElement_3("TextButton", v5, v6)

    return createElement("ScreenGui", v3, v4)
end