-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Shortcuts.ShortcutBar
-- Decompile time: 6.47 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local GamepadConnector = require(ChromeShared.Parent.Parent.TopBar.Components.GamepadConnector)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local ShortcutBar = UIBlox.App.Navigation.ShortcutBar

require(CorePackages.Workspace.Packages.Chrome)

local Constants = require(ChromeShared.Unibar.Constants)
local ViewportUtil = require(ChromeShared.Service.ViewportUtil)
local useObservableValue = require(ChromeShared.Hooks.useObservableValue)
local useTokens = Foundation.Hooks.useTokens
local useDrawerAnimating = require(CorePackages.Workspace.Packages.Drawer).Hooks.useDrawerAnimating
local Service = require(ChromeShared.Service)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local FFlagGamepadIconSupportCheck = SharedFlags.FFlagGamepadIconSupportCheck
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnableDrawerAnimatingHook = SharedFlags.FFlagEnableDrawerAnimatingHook
local getSideSheetVisibility = (require(CorePackages.Workspace.Packages.InExperienceSideSheet)).getSideSheetVisibility

function ChromeShortcutBar(a1)
    -- Line: 33
    -- upvalues: React (val), useTokens (val), useObservableValue (val), ViewportUtil (val)
    -- upvalues: FFlagGamepadIconSupportCheck (val), GamepadConnector (val), Service (val), UserInputService (val)
    -- upvalues: isSpatial (val), FFlagEnableConsoleExpControls (val), isSideSheetEnabled (val)
    -- upvalues: FFlagEnableDrawerAnimatingHook (val), getSideSheetVisibility (val), useDrawerAnimating (val)
    -- upvalues: ReactRoblox (val), Constants (val), ShortcutBar (val), CoreGui (val)
    local v1, v2
    local u4, u5 = React.useState({})
    local v3, u10 = React.useState({})
    local v4, u15 = React.useBinding(false)
    local v5 = useTokens()
    local u21 = useObservableValue(ViewportUtil.screenSize)
    local u175 = React.useRef(0)

    local function checkOverflow() -- Line: 42; upvalues: u175 (val), u21 (val), u4 (val), u10 (val)
        if u21.X < u175.current then
            local v1 = 1

            for i, j in u4 do
                if j.displayPriority <= u4[v1].displayPriority then
                    v1 = i
                end
            end

            local v2 = table.clone(u4)
            table.remove(v2, v1)
            u10(v2)
        end
    end

    local v6 = {u21}

    React.useEffect(
        function() -- Line: 59; upvalues: u10 (val), checkOverflow (val)
            u10({})
            checkOverflow()
        end,
        v6
    )

    React.useEffect(
        function()
            -- Line: 64
            -- upvalues: FFlagGamepadIconSupportCheck (upval), GamepadConnector (upval), Service (upval), u5 (val)
            -- upvalues: u10 (val), UserInputService (upval), isSpatial (upval), FFlagEnableConsoleExpControls (upval)
            -- upvalues: u15 (val)
            local function updateShortcuts()
                -- Line: 65
                -- upvalues: FFlagGamepadIconSupportCheck (upval), GamepadConnector (upval), Service (upval), u5 (upval)
                -- upvalues: u10 (upval)
                if FFlagGamepadIconSupportCheck and not GamepadConnector:getGamepadActive():get() then
                    return
                end

                local v1 = Service:getCurrentShortcuts()
                u5(v1)
                u10({})
            end

            Service:onShortcutBarChanged():connect(updateShortcuts)

            if FFlagGamepadIconSupportCheck then
                UserInputService.LastInputTypeChanged:Connect(updateShortcuts)
            end

            if not isSpatial() then
                local u21 = GamepadConnector:getShowTopBar()
                local u25 = GamepadConnector:getGamepadActive()

                if FFlagEnableConsoleExpControls then
                    local function shouldHideShortcutBar()
                        -- Line: 84
                        -- upvalues: u21 (val), u25 (val), Service (upval)
                        local v1 = not u21:get() or not u25:get()
                        Service:setHideShortcutBar("TopBar", v1)
                    end

                    local v1 = not u21:get() or not u25:get()

                    Service:setHideShortcutBar("TopBar", v1)
                    u21:connect(shouldHideShortcutBar)
                    u25:connect(shouldHideShortcutBar)

                    return
                end

                local function shouldShowShortcutBar() -- Line: 92; upvalues: u21 (val), u25 (val), u15 (upval)
                    local v1 = u21:get() and u25:get()
                    u15(v1)
                end

                u21:connect(shouldShowShortcutBar)
                u25:connect(shouldShowShortcutBar)
            end
        end,
        {}
    )

    if isSideSheetEnabled and FFlagEnableDrawerAnimatingHook then
        local u42 = getSideSheetVisibility(false)
        local u44 = useDrawerAnimating()
        v1 = {u42, u44}

        React.useEffect(
            function() -- Line: 109; upvalues: Service (upval), u42 (val), u44 (val)
                Service:setHideShortcutBar("SideSheet", u42 or u44)
            end,
            v1
        )
    end

    local v7 = if not (#v3 > 0) then u4 else v3
    local v8 = {}
    local v9 = nil
    v1 = nil

    for i, j in v7, v9, v1 do
        if j.label then
            v2 = {icon = "", text = ""}

            if j.icon then
                v2.icon = j.icon
            end

            v2.text = j.label
            table.insert(v8, v2)
        end
    end

    local createPortal = ReactRoblox.createPortal
    v9 = {}
    local createElement = React.createElement
    local v10 = {
        Name = "ShortcutBar",
        DisplayOrder = Constants.SHORTCUTBAR_DISPLAYORDER,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Enabled = if not FFlagEnableConsoleExpControls then v4 else nil,
    }
    v2 = {}
    local createElement_2 = React.createElement
    local v11 = {
        Name = "ShortcutBarWrapper",
        AutomaticSize = Enum.AutomaticSize.XY,
        Position = UDim2.new(0.5, 0, 1, if not v5 then 0 else -v5.Gap.Medium),
        AnchorPoint = Vector2.new(0.5, 1),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
    }

    v11[React.Change.AbsoluteSize] = function(a1) -- Line: 144; upvalues: u175 (val), checkOverflow (val)
        u175.current = a1.AbsoluteSize.X
        checkOverflow()
    end

    v2[1] = createElement_2(
        "Frame",
        v11,
        {
            Layout = React.createElement("UIListLayout"),
            React.createElement(
                ShortcutBar,
                {items = v8}
            ),
        }
    )
    v9.Name = createElement("ScreenGui", v10, v2)

    return createPortal(v9, CoreGui)
end

return ChromeShortcutBar