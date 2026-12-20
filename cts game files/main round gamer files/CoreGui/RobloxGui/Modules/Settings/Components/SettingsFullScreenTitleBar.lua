-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.SettingsFullScreenTitleBar
-- Decompile time: 5.90 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local Promise = InGameMenuDependencies.Promise

require(CorePackages.Packages.Dash)

local t = InGameMenuDependencies.t
local InGameMenu = RobloxGui.Modules.InGameMenu
local Constants = require(InGameMenu.Resources.Constants)
local FullscreenTitleBar = UIBlox.App.Bar.FullscreenTitleBar
local ExternalEventConnection = require(InGameMenu.Utility.ExternalEventConnection)
local GetDefaultQualityLevel = require(CorePackages.Workspace.Packages.AppCommonLib).GetDefaultQualityLevel
local renderWithCoreScriptsStyleProvider = require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local GetFIntFullscreenTitleBarTriggerDelayMillis = require(InGameMenu.Flags.GetFIntFullscreenTitleBarTriggerDelayMillis)
local u74 = Roact.PureComponent:extend("SettingsFullScreenTitleBar")
u74.validateProps = t.strictInterface({
    titleText = t.optional(t.string),
    onClose = t.optional(t.callback),
    _mockFullScreen = t.optional(t.boolean),
})
u74.defaultProps = {titleText = "Roblox"}

function u74.init(a1) -- Line: 44
    a1:setState({isTriggered = false})

    function a1.show() -- Line: 49; upvalues: a1 (val)
        a1:setTriggered(true)
    end

    function a1.hide() -- Line: 52; upvalues: a1 (val)
        a1:setTriggered(false)
    end

    function a1.cancel() -- Line: 55; upvalues: a1 (val)
        a1:unsetTriggered()
    end

    function a1.onFullscreenChanged() -- Line: 58; upvalues: a1 (val)
        a1:unsetTriggered()
        a1:setState({isTriggered = false})
    end
end

function u74:setTriggered(a2)
    -- Line: 66
    -- upvalues: UserGameSettings (val), Promise (val), GetFIntFullscreenTitleBarTriggerDelayMillis (val)
    self:unsetTriggered()

    if UserGameSettings:InFullScreen() or self.props._mockFullScreen then
        self.triggerPromise = (Promise.delay((GetFIntFullscreenTitleBarTriggerDelayMillis()) / 1000)):andThenCall(function()
            -- Line: 69
            -- upvalues: self (val), a2 (val)
            self.triggerPromise = nil
            self:setState({isTriggered = a2})
        end)
    end
end

function u74:unsetTriggered() -- Line: 78
    if self.triggerPromise then
        self.triggerPromise:cancel()

        self.triggerPromise = nil
    end
end

function u74.toggleFullscreen(a1) -- Line: 85; upvalues: GuiService (val)
    GuiService:ToggleFullscreen()
end

function u74.leaveGame(a1) -- Line: 89; upvalues: GuiService (val), RunService (val), GetDefaultQualityLevel (val)
    GuiService.SelectedCoreObject = nil
    RunService.RenderStepped:Wait()
    RunService.RenderStepped:Wait()
    game:Shutdown()

    settings().Rendering.QualityLevel = GetDefaultQualityLevel()
end

function u74.render(a1)
    -- Line: 103
    -- upvalues: Roact (val), CoreGui (val), Constants (val), ExternalEventConnection (val), UserGameSettings (val)
    -- upvalues: FullscreenTitleBar (val), renderWithCoreScriptsStyleProvider (val)
    local createElement = Roact.createElement
    local Portal = Roact.Portal
    local v1 = {}
    local createElement_2 = Roact.createElement
    local v2 = {
        Enabled = true,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = Constants.DisplayOrder.FullscreenTitleBar,
    }
    local v3 = {
        FullscreenChangedEvent = Roact.createElement(
            ExternalEventConnection,
            {
                event = UserGameSettings.FullscreenChanged,
                callback = a1.onFullscreenChanged,
            }
        ),
    }
    local createElement_4 = Roact.createElement
    local v4 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 1)}
    v4[Roact.Event.MouseEnter] = a1.show
    v4[Roact.Event.MouseLeave] = a1.cancel
    v3.TriggerArea = createElement_4("Frame", v4)
    local createElement_5 = Roact.createElement
    v4 = {
        title = a1.props.titleText,
        isTriggered = a1.state.isTriggered,
        onDisappear = a1.hide,
        onHover = a1.cancel,
        exitFullscreen = a1.toggleFullscreen,
    }
    local onClose = a1.props.onClose or a1.leaveGame
    v4.closeRoblox = onClose
    v3.Bar = createElement_5(FullscreenTitleBar, v4)
    v1.InGameFullscreenTitleBarScreen = createElement_2("ScreenGui", v2, v3)

    return renderWithCoreScriptsStyleProvider({
        FullscreenTitleBar = createElement(
            Portal,
            {target = CoreGui},
            v1
        ),
    })
end

function u74.willUnmount(a1) -- Line: 139
    a1:unsetTriggered()
end

return {
    mount = function(a1, a2, a3) -- Line: 144; upvalues: Roact (val), u74 (val); types: a2: userdata?, a3: string?
        return Roact.mount(
            Roact.createElement(
                u74,
                a1 or {}
            ),
            a2,
            a3
        )
    end,
    update = function(a1, a2) -- Line: 147; upvalues: Roact (val), u74 (val)
        return Roact.update(a1, Roact.createElement(u74, a2))
    end,
    unmount = function(a1) -- Line: 150; upvalues: Roact (val)
        return Roact.unmount(a1)
    end,
}