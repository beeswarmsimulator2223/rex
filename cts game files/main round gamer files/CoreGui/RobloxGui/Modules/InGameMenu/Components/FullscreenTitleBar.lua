-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.FullscreenTitleBar
-- Decompile time: 7.79 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local GuiService = game:GetService("GuiService")
local AppStorageService = game:GetService("AppStorageService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Promise = InGameMenuDependencies.Promise
local FullscreenTitleBar = UIBlox.App.Bar.FullscreenTitleBar
local Parent = script.Parent.Parent
local InGameMenuPolicy = require(Parent.InGameMenuPolicy)
local OpenEducationalPopup = require(Parent.Thunks.OpenEducationalPopup)
local StartLeavingGame = require(Parent.Actions.StartLeavingGame)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local UserLocalStore = require(Parent.Utility.UserLocalStore)
local GetFIntFullscreenTitleBarTriggerDelayMillis = require(Parent.Flags.GetFIntFullscreenTitleBarTriggerDelayMillis)
local GetFFlagFullscreenTitleBarInjectGameServices = require(Parent.Flags.GetFFlagFullscreenTitleBarInjectGameServices)
local GetFFlagFixFullscreenTitleBarPromiseCancel = require(Parent.Flags.GetFFlagFixFullscreenTitleBarPromiseCancel)
local v1 = Roact.PureComponent:extend("FullscreenTitleBar")
v1.validateProps = t.strictInterface({
    titleText = t.optional(t.string),
    displayOrder = t.integer,
    isMenuOpen = t.boolean,
    isEducationalPopupEnabled = t.boolean,
    maxDisplayCount = t.integer,
    openEducationalPopup = t.callback,
    startLeavingGame = t.callback,
    userGameSettings = t.optional(t.union(t.Instance, t.table)),
    guiService = t.optional(t.union(t.Instance, t.table)),
    appStorageService = t.optional(t.union(t.Instance, t.table)),
})
v1.defaultProps = {
    titleText = "Roblox",
    userGameSettings = UserGameSettings,
    guiService = GuiService,
    appStorageService = AppStorageService,
}

function v1.init(a1)
    -- Line: 55
    -- upvalues: GetFFlagFullscreenTitleBarInjectGameServices (val), UserGameSettings (val), GuiService (val)
    -- upvalues: AppStorageService (val), GetFIntFullscreenTitleBarTriggerDelayMillis (val), Promise (val)
    -- upvalues: UserLocalStore (val), GetFFlagFixFullscreenTitleBarPromiseCancel (val)
    a1.userGameSettings = GetFFlagFullscreenTitleBarInjectGameServices() and a1.props.userGameSettings
        or UserGameSettings
    a1.guiService = GetFFlagFullscreenTitleBarInjectGameServices() and a1.props.guiService
        or GuiService
    a1.appStorageService = GetFFlagFullscreenTitleBarInjectGameServices()
        and a1.props.appStorageService
        or AppStorageService

    a1:setState({isTriggered = false, fullscreenEnabled = a1.userGameSettings:InFullScreen()})

    function a1.onFullscreenChanged(a1_2) -- Line: 67; upvalues: a1 (val)
        a1:setState({isTriggered = false, fullscreenEnabled = a1_2})
    end

    function a1.triggerTitleBar()
        -- Line: 74
        -- upvalues: GetFIntFullscreenTitleBarTriggerDelayMillis (upval), a1 (val), Promise (upval)
        local v1 = GetFIntFullscreenTitleBarTriggerDelayMillis() / 1000

        if v1 > 0 then
            a1.triggerTitleBarPromise = (Promise.delay(v1)):andThenCall(function() -- Line: 77; upvalues: a1 (upval)
                a1.triggerTitleBarPromise = nil

                if not a1.state.isTriggered then
                    a1:setState({isTriggered = true})
                end
            end)
            return
        end

        if not a1.state.isTriggered then
            a1:setState({isTriggered = true})
        end
    end

    function a1.cancelTriggerTitleBar() -- Line: 94; upvalues: a1 (val)
        if a1.triggerTitleBarPromise then
            a1.triggerTitleBarPromise:cancel()

            a1.triggerTitleBarPromise = nil
        end
    end

    function a1.hideTitleBar() -- Line: 101; upvalues: a1 (val)
        if a1.state.isTriggered then
            a1:setState({isTriggered = false})
        end
    end

    function a1.exitFullscreen() -- Line: 109; upvalues: a1 (val)
        a1.hideTitleBar()
        a1.guiService:ToggleFullscreen()
    end

    function a1.closeRoblox() -- Line: 114; upvalues: a1 (val), UserLocalStore (upval)
        a1.hideTitleBar()

        if a1.props.isEducationalPopupEnabled then
            a1.props.openEducationalPopup(a1.guiService, UserLocalStore.new(), a1.props.maxDisplayCount)
            return
        end

        a1.props.startLeavingGame()
    end

    function a1.onDisappear()
        -- Line: 125
        -- upvalues: a1 (val), GetFFlagFixFullscreenTitleBarPromiseCancel (upval), Promise (upval)
        if a1.hideTitleBarPromise then
            if not GetFFlagFixFullscreenTitleBarPromiseCancel() then
                a1.hideTitleBarPromise.cancel()
            else
                a1.hideTitleBarPromise:cancel()
            end

            a1.hideTitleBarPromise = nil
        end

        a1.hideTitleBarPromise = (Promise.delay(0.5)):andThenCall(function() -- Line: 135; upvalues: a1 (upval)
            a1.hideTitleBarPromise = nil
            a1.hideTitleBar()
        end)
    end

    function a1.mouseReenter() -- Line: 141; upvalues: a1 (val)
        if a1.state.isTriggered and a1.hideTitleBarPromise then
            a1.hideTitleBarPromise:cancel()

            a1.hideTitleBarPromise = nil
        end
    end
end

function v1.render(a1)
    -- Line: 149
    -- upvalues: Roact (val), ExternalEventConnection (val), CoreGui (val), FullscreenTitleBar (val)
    local createFragment = Roact.createFragment
    local v1 = {
        FullscreenChangedEvent = Roact.createElement(
            ExternalEventConnection,
            {
                event = a1.userGameSettings.FullscreenChanged,
                callback = a1.onFullscreenChanged,
            }
        ),
    }
    local createElement_2 = Roact.createElement
    local Portal = Roact.Portal
    local v2 = {}
    local createElement_3 = Roact.createElement
    local v3 = {
        IgnoreGuiInset = true,
        Enabled = a1.state.fullscreenEnabled,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = a1.props.displayOrder,
    }
    local v4 = {}
    local createElement_4 = Roact.createElement
    local v5 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 1)}
    v5[Roact.Event.MouseEnter] = a1.triggerTitleBar
    v5[Roact.Event.MouseLeave] = a1.cancelTriggerTitleBar
    v4.TriggerArea = createElement_4("Frame", v5)
    v4.Bar = Roact.createElement(
        FullscreenTitleBar,
        {
            title = a1.props.titleText,
            isTriggered = a1.state.isTriggered,
            onDisappear = a1.onDisappear,
            onHover = a1.mouseReenter,
            exitFullscreen = a1.exitFullscreen,
            closeRoblox = a1.closeRoblox,
        }
    )
    v2.InGameFullscreenTitleBarScreen = createElement_3("ScreenGui", v3, v4)
    v1.FullscreenTitleBar = createElement_2(
        Portal,
        {target = CoreGui},
        v2
    )

    return createFragment(v1)
end

function v1.didUpdate(a1, a2) -- Line: 184
    if not a2.isMenuOpen and a1.props.isMenuOpen then
        a1.hideTitleBar()
    end
end

function v1.willUnmount(a1) -- Line: 190
    if a1.hideTitleBarPromise then
        a1.hideTitleBarPromise:cancel()
    end

    if a1.triggerTitleBarPromise then
        a1.triggerTitleBarPromise:cancel()
    end
end

v1 = InGameMenuPolicy.connect(function(a1, a2) -- Line: 200
    return {
        isEducationalPopupEnabled = a1.enableEducationalPopup(),
        maxDisplayCount = a1.educationalPopupMaxDisplayCount(),
    }
end)(v1)

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 207
        return {isMenuOpen = a1.isMenuOpen}
    end,
    function(a1) -- Line: 211; upvalues: OpenEducationalPopup (val), StartLeavingGame (val)
        return {
            openEducationalPopup = function(a1_2, a2, a3) -- Line: 213; upvalues: a1 (val), OpenEducationalPopup (upval)
                return a1(OpenEducationalPopup(a1_2, a2, a3))
            end,
            startLeavingGame = function() -- Line: 216; upvalues: a1 (val), StartLeavingGame (upval)
                a1(StartLeavingGame())
            end,
        }
    end
)(v1)