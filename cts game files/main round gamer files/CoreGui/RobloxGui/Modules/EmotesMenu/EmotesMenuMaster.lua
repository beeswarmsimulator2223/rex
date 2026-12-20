-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.EmotesMenuMaster
-- Decompile time: 18.24 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalizationService = game:GetService("LocalizationService")
local StarterGui = game:GetService("StarterGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Signals = require(CorePackages.Packages.Signals)
local InExperienceTopBar = require(CorePackages.Workspace.Packages.InExperienceTopBar)
local ColorMode = require(CorePackages.Packages.Foundation).Enums.ColorMode
local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Actions = Parent_2.Actions
local Components = Parent_2.Components
local Reducers = Parent_2.Reducers
local Thunks = Parent_2.Thunks
local Utility = Parent_2.Utility
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local Features = if not FFlagEnableNewBackpack then
    nil
else
    require(CorePackages.Workspace.Packages.System).Features
local BackpackScript = if FFlagEnableNewBackpack then nil else require(Parent.BackpackScript)
local TenFootInterface = require(Parent.TenFootInterface)
local Constants = require(Parent.TopBar.Constants)
local FFlagTopBarSignalizeSetCores = InExperienceTopBar.Flags.FFlagTopBarSignalizeSetCores
local Constants_2 = UIBlox.App.Style.Constants
local UiModeStyleProvider = require(CorePackages.Workspace.Packages.Style).UiModeStyleProvider
local CanPlayEmotes = require(Utility.CanPlayEmotes)
local Constants_3 = require(Parent_2.Constants)
local EmotesMenu = require(Components.EmotesMenu)
local EmotesMenuReducer = require(Reducers.EmotesMenuReducer)
local OpenMenu = require(Thunks.OpenMenu)
local HideMenu = require(Actions.HideMenu)
local EmotesChanged = require(Actions.EmotesChanged)
local EquippedEmotesChanged = require(Actions.EquippedEmotesChanged)
local NumberEmotesLoadedChanged = require(Actions.NumberEmotesLoadedChanged)
local SetGuiInset = require(Actions.SetGuiInset)
local SetLayout = require(Actions.SetLayout)
local SetLocale = require(Actions.SetLocale)
local u180 = {}
u180.__index = u180

local function isClient() -- Line: 67; upvalues: RunService (val)
    return RunService:IsClient() and not RunService:IsEdit() and not RunService:IsRunMode()
end

function u180:isOpen() -- Line: 71
    return self.store:getState().displayOptions.menuVisible
end

function u180.isEmotesLoaded(a1) -- Line: 75
    return 0 < a1.store:getState().emotesPage.numberEmotesLoaded
end

function u180:open() -- Line: 79; upvalues: OpenMenu (val)
    self.store:dispatch((OpenMenu()))
end

function u180:close() -- Line: 83; upvalues: HideMenu (val)
    self.store:dispatch((HideMenu()))
end

function u180:setTopBarEnabled(a2) -- Line: 87; upvalues: StarterGui (val)
    self.topBarEnabled = a2
    local CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu)

    if a2 and CoreGuiEnabled and self.canPlayEmotes then
        self:_mount()
        return
    end

    self:_unmount()
end

function u180._connectCoreGuiListeners(a1)
    -- Line: 98
    -- upvalues: FFlagEnableNewBackpack (val), Features (val), BackpackScript (val)
    if FFlagEnableNewBackpack then
        Features.onVisibilityChanged(
            Features.FeatureName.Backpack,
            function(a1_2) -- Line: 100; upvalues: a1 (val)
                if not a1_2 then
                    return
                end

                if a1:isOpen() then
                    a1:close()
                end
            end
        )
        return
    end

    BackpackScript.StateChanged.Event:Connect(function(a1_2) -- Line: 110; upvalues: a1 (val)
        if not a1_2 then
            return
        end

        if a1:isOpen() then
            a1:close()
        end
    end)
end

function u180._connectApiListeners(a1) -- Line: 122; upvalues: StarterGui (val), GuiService (val)
    StarterGui.CoreGuiChangedSignal:connect(function(a1_2, a2) -- Line: 123; upvalues: a1 (val)
        if not a1.topBarEnabled or not a1.canPlayEmotes then
            return
        end

        if a1_2 ~= Enum.CoreGuiType.EmotesMenu and a1_2 ~= Enum.CoreGuiType.All then
            return
        end

        if a2 then
            a1:_mount()
            return
        end

        a1:_unmount()
    end)

    GuiService.EmotesMenuOpenChanged:Connect(function(a1_2) -- Line: 141; upvalues: a1 (val)
        if not a1_2 then
            if a1:isOpen() then
                a1:close()
            end

            return
        end

        if a1:isOpen() then
            return
        end

        a1:open()
    end)
end

function u180:_onEquippedEmotesChanged(a2) -- Line: 154; upvalues: EquippedEmotesChanged (val)
    self.store:dispatch((EquippedEmotesChanged(a2)))
end

function u180:_onEmotesChanged(a2) -- Line: 158; upvalues: EmotesChanged (val)
    self.store:dispatch((EmotesChanged(a2)))
end

function u180:_onNumberEmotesLoadedChanged(a2) -- Line: 162; upvalues: NumberEmotesLoadedChanged (val)
    self.store:dispatch((NumberEmotesLoadedChanged(a2)))
    self.EmotesLoaded:Fire(a2 > 0)
end

function u180:_onHumanoidDescriptionChanged(a2) -- Line: 167
    if self.equippedEmotesChangedConn then
        self.equippedEmotesChangedConn:Disconnect()

        self.equippedEmotesChangedConn = nil
    end

    if self.emotesChangedConn then
        self.emotesChangedConn:Disconnect()

        self.emotesChangedConn = nil
    end

    if self.numberEmotesLoadedChangedConn then
        self.numberEmotesLoadedChangedConn:Disconnect()

        self.numberEmotesLoadedChangedConn = nil
    end

    if self.humanoidDescriptionAncestryConn then
        self.humanoidDescriptionAncestryConn:Disconnect()

        self.humanoidDescriptionAncestryConn = nil
    end

    if not a2 then
        self:_onEquippedEmotesChanged({})
        self:_onEmotesChanged({})
        self:_onNumberEmotesLoadedChanged(-1)

        return
    end

    self.equippedEmotesChangedConn = a2.EquippedEmotesChanged:Connect(function(a1) -- Line: 189; upvalues: self (val)
        self:_onEquippedEmotesChanged(a1)
    end)
    self:_onEquippedEmotesChanged((a2:GetEquippedEmotes()))

    self.emotesChangedConn = a2.EmotesChanged:Connect(function(a1) -- Line: 194; upvalues: self (val)
        self:_onEmotesChanged(a1)
    end)
    self:_onEmotesChanged((a2:GetEmotes()))

    self.numberEmotesLoadedChangedConn = (a2:GetPropertyChangedSignal("NumberEmotesLoaded")):Connect(function(a1)
        -- Line: 201
        -- upvalues: self (val), a2 (val)
        self:_onNumberEmotesLoadedChanged(a2.NumberEmotesLoaded)
    end)
    self:_onNumberEmotesLoadedChanged(a2.NumberEmotesLoaded)

    self.humanoidDescriptionAncestryConn = a2.AncestryChanged:Connect(function(a1, a2_2)
        -- Line: 206
        -- upvalues: a2 (val), self (val)
        if a1 == a2 and a2_2 == nil then
            self:_onHumanoidDescriptionChanged(nil)
        end
    end)
end

function u180:_onHumanoidChanged(a2) -- Line: 218
    if self.humanoidChildAddedConn then
        self.humanoidChildAddedConn:Disconnect()

        self.humanoidChildAddedConn = nil
    end

    if self.humanoidAncestryChangedConn then
        self.humanoidAncestryChangedConn:Disconnect()

        self.humanoidAncestryChangedConn = nil
    end

    if not a2 then
        self:_onHumanoidDescriptionChanged(nil)
        return
    end

    self.humanoidChildAddedConn = a2.ChildAdded:Connect(function(a1) -- Line: 230; upvalues: self (val)
        if a1:IsA("HumanoidDescription") then
            self:_onHumanoidDescriptionChanged(a1)
        end
    end)
    local HumanoidDescription = a2:FindFirstChildOfClass("HumanoidDescription")

    if HumanoidDescription then
        self:_onHumanoidDescriptionChanged(HumanoidDescription)
    end

    self.humanoidAncestryChangedConn = a2.AncestryChanged:Connect(function(a1, a2_2)
        -- Line: 241
        -- upvalues: a2 (val), self (val)
        if a1 == a2 and a2_2 == nil then
            self:_onHumanoidChanged(nil)
        end
    end)
end

function u180:_onCharacterAdded(a2) -- Line: 251
    if self.characterChildAddedConn then
        self.characterChildAddedConn:Disconnect()

        self.characterChildAddedConn = nil
    end

    self.characterChildAddedConn = a2.ChildAdded:Connect(function(a1) -- Line: 257; upvalues: self (val)
        if a1:IsA("Humanoid") then
            self:_onHumanoidChanged(a1)
        end
    end)
    local Humanoid = a2:FindFirstChildWhichIsA("Humanoid")

    if Humanoid then
        self:_onHumanoidChanged(Humanoid)
    end
end

function u180:_connectListeners()
    -- Line: 269
    -- upvalues: LocalPlayer (ref), LocalizationService (val), SetLocale (val), CanPlayEmotes (val), StarterGui (val)
    -- upvalues: FFlagTopBarSignalizeSetCores (val), Signals (val), InExperienceTopBar (val)
    self:_connectCoreGuiListeners()
    self:_connectApiListeners()

    LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 273; upvalues: self (val)
        self:_onCharacterAdded(a1)
    end)

    if LocalPlayer.Character then
        self:_onCharacterAdded(LocalPlayer.Character)
    end

    ;(LocalizationService:GetPropertyChangedSignal("RobloxLocaleId")):Connect(function()
        -- Line: 281
        -- upvalues: self (val), SetLocale (upval), LocalizationService (upval)
        self.store:dispatch((SetLocale(LocalizationService.RobloxLocaleId)))
    end)

    CanPlayEmotes.ChangedEvent.Event:connect(function(a1) -- Line: 285; upvalues: self (val), StarterGui (upval)
        self.canPlayEmotes = a1
        local CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu)

        if a1 and self.topBarEnabled and CoreGuiEnabled then
            self:_mount()
            return
        end

        self:_unmount()
    end)

    if FFlagTopBarSignalizeSetCores then
        self.disposeEffect = Signals.createEffect(function(a1)
            -- Line: 297
            -- upvalues: InExperienceTopBar (upval), self (val)
            local GetTopBarStore = InExperienceTopBar.Stores.GetTopBarStore

            if GetTopBarStore then
                self:setTopBarEnabled(((GetTopBarStore(a1)).getTopBarCoreGuiEnabled(a1)))
            end
        end)
    end
end

function u180:_onStateChanged(a2, a3) -- Line: 306; upvalues: GuiService (val)
    if a3.displayOptions.menuVisible ~= a2.displayOptions.menuVisible then
        self.EmotesMenuToggled:Fire(a2.displayOptions.menuVisible)
        GuiService:SetEmotesMenuOpen(a2.displayOptions.menuVisible)
    end
end

function u180:_mount()
    -- Line: 314
    -- upvalues: ColorMode (val), Constants_2 (val), Roact (val), RoactRodux (val), UiModeStyleProvider (val)
    -- upvalues: EmotesMenu (val), RobloxGui (val)
    local v1 = {themeName = ColorMode.Dark, fontName = Constants_2.FontName.Gotham}

    if not self.instance then
        self.instance = Roact.mount(
            Roact.createElement(
                "Folder",
                {Name = "EmotesMenu"},
                (Roact.createElement(
                    RoactRodux.StoreProvider,
                    {store = self.store},
                    {
                        StyleProvider = Roact.createElement(
                            UiModeStyleProvider,
                            {style = v1},
                            {EmotesMenu = Roact.createElement(EmotesMenu)}
                        ),
                    }
                ))
            ),
            RobloxGui,
            "EmotesMenu"
        )
        self.MenuIsVisible = true

        self.MenuVisibilityChanged:Fire(true)
    end
end

function u180:_unmount() -- Line: 342; upvalues: Roact (val)
    if self.instance then
        Roact.unmount(self.instance)

        self.instance = nil
        self.MenuIsVisible = false

        self.MenuVisibilityChanged:Fire(false)
    end
end

function u180.new()
    -- Line: 352
    -- upvalues: u180 (val), CanPlayEmotes (val), Rodux (val), EmotesMenuReducer (val), RunService (val)
    -- upvalues: SetLocale (val), LocalizationService (val), TenFootInterface (val), SetLayout (val), Constants_3 (val)
    -- upvalues: Constants (val), RobloxGui (val), SetGuiInset (val)
    local u3 = setmetatable(
        {},
        u180
    )
    u3.canPlayEmotes = CanPlayEmotes.Value
    u3.topBarEnabled = true
    u3.EmotesMenuToggled = Instance.new("BindableEvent")
    u3.MenuIsVisible = false
    u3.MenuVisibilityChanged = Instance.new("BindableEvent")
    u3.EmotesLoaded = Instance.new("BindableEvent")
    u3.store = Rodux.Store.new(
        EmotesMenuReducer,
        {},
        {Rodux.thunkMiddleware}
    )
    local v1 = RunService:IsClient() and not RunService:IsEdit() and not RunService:IsRunMode()

    if not v1 then
        return u3
    end

    u3.store.changed:connect(function(a1, a2) -- Line: 382; upvalues: u3 (val)
        u3:_onStateChanged(a1, a2)
    end)

    u3.store:dispatch((SetLocale(LocalizationService.RobloxLocaleId)))

    if TenFootInterface:IsEnabled() then
        u3.store:dispatch((SetLayout(Constants_3.Layout.TenFoot)))
    end

    v1 = Constants.ApplyDisplayScale(Constants.TopBarHeight)

    if not RobloxGui.IgnoreGuiInset then
        u3.store:dispatch((SetGuiInset(v1)))
    end

    u3:_mount()
    u3:_connectListeners()

    return u3
end

return (u180.new())