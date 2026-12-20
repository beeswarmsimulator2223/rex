-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.FoundationStorybookMiddleware
-- Decompile time: 3.04 ms

local Parent = script:FindFirstAncestor("CoreScriptsRoactCommon").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local FoundationProvider = Foundation.FoundationProvider
local u16 = {
    Default = Foundation.Enums.ColorMode.Dark,
    Light = Foundation.Enums.ColorMode.Light,
    Dark = Foundation.Enums.ColorMode.Dark,
}
local u26 = {Default = "Desktop", Desktop = "Desktop", Console = "Console"}
local useStyleSheet = Foundation.Hooks.useStyleSheet

local function StyleLinkPortal(a1) -- Line: 25; upvalues: useStyleSheet (val), ReactRoblox (val); types: a1: table
    if useStyleSheet() and a1.overlay then
        return ReactRoblox.createPortal(nil, a1.overlay)
    end

    return nil
end

local function useCreateOverlay(a1) -- Line: 35; upvalues: React (val); types: a1: table
    local u6 = React.useRef(Instance.new("Frame"))

    if u6.current.Parent ~= a1.focus then
        u6.current.Parent = a1.focus
    end

    React.useEffect(
        function() -- Line: 43; upvalues: u6 (val)
            u6.current.Size = UDim2.fromScale(1, 1)
            u6.current.BackgroundTransparency = 1

            return function() -- Line: 47; upvalues: u6 (upval)
                u6.current:Destroy()
            end
        end,
        {}
    )

    return u6.current
end

return function(a1)
    -- Line: 62
    -- upvalues: useCreateOverlay (val), u16 (val), React (val), FoundationProvider (val), u26 (val)
    -- upvalues: StyleLinkPortal (val)
    return function(a1_2)
        -- Line: 63
        -- upvalues: useCreateOverlay (upval), u16 (upval), React (upval), FoundationProvider (upval), u26 (upval)
        -- upvalues: a1 (val), StyleLinkPortal (upval)
        -- types: a1_2: table
        local v1 = useCreateOverlay(a1_2)
        local v2 = u16[a1_2.theme]
        local createElement = React.createElement
        local v3 = {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 0),
        }
        local v4 = {
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 10),
                    PaddingBottom = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10),
                }
            ),
        }
        local createElement_3 = React.createElement
        local v5 = {colorMode = v2, device = u26[a1_2.platform], preferences = a1_2.settings}
        local settings = a1_2.settings and a1_2.settings.scale
        v5.scale = settings
        v5.overlayGui = v1
        local v6 = {
            Child = React.createElement(a1, a1_2),
            StyleLink = React.createElement(
                StyleLinkPortal,
                {overlay = v1}
            ),
        }
        v4.FoundationContext = createElement_3(FoundationProvider, v5, v6)

        return createElement("Frame", v3, v4)
    end
end