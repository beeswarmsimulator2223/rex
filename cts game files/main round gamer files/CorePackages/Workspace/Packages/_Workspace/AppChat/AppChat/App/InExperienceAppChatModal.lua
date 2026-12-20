-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.InExperienceAppChatModal
-- Decompile time: 16.67 ms

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Tokens = require(Parent.UIBlox).App.Style.Tokens
local ColorMode = require(Parent.Foundation).Enums.ColorMode
local SharedFlags = require(Parent.SharedFlags)
local u31 = SharedFlags.getFFlagSettingsHubIndependentBackgroundVisibility()
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local getFFlagAppChatInExperienceTabBarAdjustment = require(AppChat.Flags.getFFlagAppChatInExperienceTabBarAdjustment)
local EnumScreens = require(AppChat.EnumScreens)
local ChatSessionRefCount = require(AppChat.Hooks.ChatSessionRefCount)
local u44 = {}
u44.__index = u44

local function getRootedNavigationStore() -- Line: 25; upvalues: AppChat (val)
    return require(AppChat.Stores.GetRootedNavigationStore)(false)
end

local function isSupportedRootedRoute(a1) -- Line: 39; upvalues: EnumScreens (val); types: a1: table
    local params = a1.params
    local conversationId = if not params then nil else params.conversationId
    local v1 = false

    if a1.screen == EnumScreens.ChatDetails then
        v1 = false

        if params ~= nil then
            v1 = false

            if params.rooted == true then
                v1 = false

                if type(conversationId) == "string" then
                    v1 = conversationId ~= ""
                end
            end
        end
    end

    return v1
end

function u44._new() -- Line: 112; upvalues: u44 (val)
    local v1 = {
        _visible = false,
        _wasVisible = false,
        unreadCount = 0,
        hasReceivedInitialUnreadCount = false,
        currentSquadId = "",
        _reserveChatSessionOnClose = false,
        topMargin = 12,
        visibilitySignal = Instance.new("BindableEvent"),
        unreadCountSignal = Instance.new("BindableEvent"),
        initialUnreadCountSignal = Instance.new("BindableEvent"),
        currentSquadIdSignal = Instance.new("BindableEvent"),
        requestedRouteSignal = Instance.new("BindableEvent"),
    }
    setmetatable(v1, u44)

    return v1
end

function u44.initialize(a1, a2, a3, a4, a5, a6)
    -- Line: 134
    -- upvalues: Tokens (val), ColorMode (val), getFFlagAppChatInExperienceTabBarAdjustment (val)
    -- types: a2: number?
    if a2 then
        a1.topMargin = a2
    end

    a1.settingsHub = a3
    a1._foundationTokens = Tokens.getFoundationTokensDefaultScale(ColorMode.Dark)

    if getFFlagAppChatInExperienceTabBarAdjustment() then
        a1.viewportUtil = a4
    end

    a1.chatSelector = a5
    a1.playerListManager = a6
end

function u44:setVisible(a2, a3)
    -- Line: 158
    -- upvalues: AppChat (val), ChatSessionRefCount (val), CoreGui (val)
    -- upvalues: getFFlagAppChatInExperienceTabBarAdjustment (val), GuiService (val)
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), Parent (val), u31 (val)
    -- types: a2: boolean, a3: string?
    if not a2 then
        require(AppChat.Stores.GetRootedNavigationStore)(false).cancelNavigation()
    end

    if a2 == self._visible then
        return
    end

    if not a2 and self._reserveChatSessionOnClose then
        self._reserveChatSessionOnClose = false

        if ChatSessionRefCount.getReservations() == 0 then
            ChatSessionRefCount.reserve()
        end
    end

    self._visible = a2
    self.visibilitySignal:Fire(a2, a3)

    if not a2 then
        if FFlagKeepSideSheetOpenBesideMenu then
            self:_stopWatchingAreaBesideSideSheet()
            require(Parent.InExperienceSideSheetStore.releaseWindowBesideSideSheet)(require(Parent.InExperienceSideSheetStore.Constants).IntegrationIds.ConnectDropdown, require(Parent.InExperienceSideSheetStore.AnalyticsConstants).Source.FriendsChatClosed)
        end

        if FFlagKeepSideSheetOpenBesideMenu then
            local _standAloneLayout = self._standAloneLayout

            if _standAloneLayout then
                _standAloneLayout.uiPadding:Destroy()
                _standAloneLayout.uiListLayout:Destroy()
                _standAloneLayout.uiSizeConstraint:Destroy()
            end

            self._standAloneLayout = nil
            self.areaBesideSideSheet = nil
        end

        if self.frame and self.frame.Parent then
            self.frame.Parent:Destroy()

            self.frame = nil
        end

        if self.chatSelector then
            self.chatSelector:HideTemp("AppChat", false)
        end

        if self.playerListManager then
            self.playerListManager:HideTemp("AppChat", false)
        end
    else
        if self.chatSelector then
            self.chatSelector:HideTemp("AppChat", true)
        end

        if self.playerListManager then
            self.playerListManager:HideTemp("AppChat", true)
        end

        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.DisplayOrder = game:DefineFastInt("AppChatInExperienceStandaloneContainerDisplayOrder", 4)
        ScreenGui.Parent = CoreGui
        ScreenGui.Name = "InExperienceAppChatModal"
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingTop = UDim.new(0, self.topMargin)
        UIPadding.PaddingRight = UDim.new(0, 12)
        UIPadding.PaddingBottom = UDim.new(0, 0)
        UIPadding.PaddingLeft = UDim.new(0, 12)
        UIPadding.Parent = ScreenGui
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIListLayout.Parent = ScreenGui
        local ImageButton = Instance.new("ImageButton")
        ImageButton.BorderSizePixel = 0
        ImageButton.AutoButtonColor = false
        ImageButton.Modal = true
        ImageButton.BackgroundTransparency = self._foundationTokens.Color.OverMedia.OverMedia_0.Transparency
        ImageButton.BackgroundColor3 = self._foundationTokens.Color.OverMedia.OverMedia_0.Color3
        ImageButton.Size = UDim2.fromScale(1, 1)
        ImageButton.Visible = true
        ImageButton.Parent = ScreenGui

        if getFFlagAppChatInExperienceTabBarAdjustment() and self.viewportUtil then
            local function v1() -- Line: 219; upvalues: self (val), UIPadding (val), GuiService (upval)
                local v1 = self.viewportUtil.screenSize:get()

                if v1 and v1.X and v1.Y then
                    if v1.X < v1.Y then
                        UIPadding.PaddingBottom = UDim.new(0, 0)
                        return
                    end

                    UIPadding.PaddingBottom = UDim.new(0, GuiService:GetSafeZoneOffsets().bottom)
                end
            end

            self.viewportUtil.screenSize:connect(v1)
            v1()
        end

        local UISizeConstraint = Instance.new("UISizeConstraint")
        UISizeConstraint.MaxSize = Vector2.new(850, 780)
        UISizeConstraint.Parent = ImageButton
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0, 8)
        UICorner.Parent = ImageButton
        self.frame = ImageButton

        if FFlagKeepSideSheetOpenBesideMenu then
            self._standAloneLayout = {
                screenGui = ScreenGui,
                frame = ImageButton,
                displayOrder = ScreenGui.DisplayOrder,
                backgroundTransparency = ImageButton.BackgroundTransparency,
                uiPadding = UIPadding,
                uiListLayout = UIListLayout,
                uiSizeConstraint = UISizeConstraint,
            }
            self:_watchAreaBesideSideSheet()
        end
    end

    if self.settingsHub and u31 then
        self.settingsHub:SetBackgroundVisibility(a2, false)
    end
end

function u44:_watchAreaBesideSideSheet() -- Line: 312; upvalues: Parent (val)
    self:_stopWatchingAreaBesideSideSheet()

    local Signals = require(Parent.Signals)
    local getClaimedWindowAreaBesideSideSheet = require(Parent.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet)
    local ConnectDropdown = (require(Parent.InExperienceSideSheetStore.Constants)).IntegrationIds.ConnectDropdown
    self._areaBesideSideSheetCleanup = Signals.createEffect(function(a1)
        -- Line: 318
        -- upvalues: self (val), getClaimedWindowAreaBesideSideSheet (val), ConnectDropdown (val)
        self:setAreaBesideSideSheet((getClaimedWindowAreaBesideSideSheet(ConnectDropdown, a1)))
    end)
end

function u44:_stopWatchingAreaBesideSideSheet() -- Line: 323
    local _areaBesideSideSheetCleanup = self._areaBesideSideSheetCleanup
    self._areaBesideSideSheetCleanup = nil

    if _areaBesideSideSheetCleanup then
        _areaBesideSideSheetCleanup()
    end
end

function u44:setAreaBesideSideSheet(a2) -- Line: 334; upvalues: Parent (val); types: a2: table?
    local _standAloneLayout = self._standAloneLayout

    if _standAloneLayout ~= nil and _standAloneLayout.frame.Parent ~= nil then
        local screenGui = _standAloneLayout.screenGui
        local frame = _standAloneLayout.frame

        if a2 ~= nil then
            self.areaBesideSideSheet = a2
            screenGui.DisplayOrder = require(Parent.InExperienceSideSheetStore.Constants).FriendsChatFrameDisplayOrder
            screenGui.IgnoreGuiInset = true
            _standAloneLayout.uiPadding.Parent = nil
            _standAloneLayout.uiListLayout.Parent = nil
            _standAloneLayout.uiSizeConstraint.Parent = nil
            frame.Modal = false
            frame.Active = false
            frame.BackgroundTransparency = 0
            frame.AnchorPoint = Vector2.zero
            frame.Position = UDim2.fromOffset(a2.position.X, a2.position.Y)
            frame.Size = UDim2.fromOffset(a2.size.X, a2.size.Y)

            return
        end

        if self.areaBesideSideSheet == nil then
            return
        end

        self.areaBesideSideSheet = nil
        screenGui.DisplayOrder = _standAloneLayout.displayOrder
        screenGui.IgnoreGuiInset = false
        _standAloneLayout.uiPadding.Parent = screenGui
        _standAloneLayout.uiListLayout.Parent = screenGui
        _standAloneLayout.uiSizeConstraint.Parent = frame
        frame.Modal = true
        frame.Active = true
        frame.BackgroundTransparency = _standAloneLayout.backgroundTransparency
        frame.AnchorPoint = Vector2.zero
        frame.Position = UDim2.new()
        frame.Size = UDim2.fromScale(1, 1)
    end
end

function u44.toggleVisibility(a1) -- Line: 381
    if a1.default then
        a1.default:setVisible(not a1.default._visible)
    end
end

function u44.getVisible(a1) -- Line: 389
    return a1.default._visible
end

function u44.setUnreadCount(a1, a2) -- Line: 394; types: a1: table, a2: number
    a1.default.unreadCount = a2
    a1.default.unreadCountSignal:Fire(a2)
end

function u44.markInitialUnreadCountReceived(a1, a2) -- Line: 402; types: a1: table, a2: number
    if a1.default.hasReceivedInitialUnreadCount then
        return
    end

    a1.default.hasReceivedInitialUnreadCount = true
    a1.default.initialUnreadCountSignal:Fire(a2)
end

function u44.setCurrentSquadId(a1, a2) -- Line: 410; types: a1: table, a2: string
    a1.default.currentSquadId = a2
    a1.default.currentSquadIdSignal:Fire(a2)
end

function u44:reserveChatSessionOnClose() -- Line: 418
    self._reserveChatSessionOnClose = true
end

function u44.openToScreen(a1, a2) -- Line: 422; upvalues: AppChat (val), EnumScreens (val); types: a2: table
    local v1 = a2
    local v2 = require(AppChat.Stores.GetRootedNavigationStore)(false)
    local params = a2.params
    local conversationId = if not params then nil else params.conversationId
    local v3 = false

    if a2.screen == EnumScreens.ChatDetails then
        v3 = false

        if params ~= nil then
            v3 = false

            if params.rooted == true then
                v3 = false

                if type(conversationId) == "string" then
                    v3 = conversationId ~= ""
                end
            end
        end
    end

    if not v3 then
        v2.cancelNavigation()
    else
        v3 = table.clone(a2.params)
        v3.rootedNavigationRequestId = v2.beginNavigation()
        v1 = {screen = a2.screen, params = v3}
    end

    a1.requestedRoute = v1
    a1.requestedRouteSignal:Fire(v1)

    if a2.params and a2.params.rooted == true then
        a1:reserveChatSessionOnClose()
    end

    a1:setVisible(true, if not v1.params then nil else v1.params.entryPoint)
end

function u44.clearRequestedRoute(a1) -- Line: 448
    a1.requestedRoute = nil
    a1.requestedRouteSignal:Fire(nil)
end

u44.default = u44._new()

return u44