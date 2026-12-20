-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions["Reactions.storybook"]
-- Decompile time: 4.43 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local success, err = pcall(function() -- Line: 8; upvalues: Parent (val)
    return require(Parent.Dev.ReactRoblox)
end)

if not success then
    local Packages = script:FindFirstAncestor("Packages")
    err = require(Packages.ReactRoblox)
end

local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local FoundationProvider = Foundation.FoundationProvider
local useStyleSheet = Foundation.Hooks.useStyleSheet

local function StyleLinkPortal(a1)
    -- Line: 22
    -- upvalues: useStyleSheet (val), err (ref), React (val)
    -- types: a1: table
    return err.createPortal(
        React.createElement(
            "StyleLink",
            {StyleSheet = useStyleSheet()}
        ),
        a1.overlay
    )
end

return {
    name = Reactions.Name,
    roact = React,
    reactRoblox = err,
    mapStory = function(a1)
        -- Line: 36
        -- upvalues: React (val), FoundationProvider (val), ColorMode (val), Device (val), StyleLinkPortal (val)
        return function(a1_2)
            -- Line: 37
            -- upvalues: React (upval), FoundationProvider (upval), ColorMode (upval), Device (upval), a1 (val)
            -- upvalues: StyleLinkPortal (upval)
            local v1 = React.useRef(nil)

            if v1.current == nil then
                local Frame = Instance.new("Frame")
                Frame.Name = "FoundationOverlay"
                Frame.Size = UDim2.fromScale(1, 1)
                Frame.BackgroundTransparency = 1
                Frame.ZIndex = 1000
                v1.current = Frame
            end

            local current = v1.current

            if current.Parent ~= a1_2.focus then
                current.Parent = a1_2.focus
            end

            local v2 = {current}
            React.useEffect(
                function() -- Line: 53; upvalues: current (val)
                    return function() -- Line: 54; upvalues: current (upval)
                        current:Destroy()
                    end
                end,
                v2
            )

            local createElement = React.createElement
            local v3 = FoundationProvider
            v2 = {}
            local Dark = ColorMode[a1_2.theme] or ColorMode.Dark
            v2.colorMode = Dark
            local Desktop = Device[a1_2.platform] or Device.Desktop
            v2.device = Desktop
            v2.overlayGui = current

            return createElement(
                v3,
                v2,
                {
                    Story = React.createElement(a1, a1_2),
                    StyleLink = React.createElement(
                        StyleLinkPortal,
                        {overlay = current}
                    ),
                }
            )
        end
    end,
    storyRoots = {Reactions},
}