-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives["init.storybook"]
-- Decompile time: 2.33 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local useStyleSheet = Foundation.Hooks.useStyleSheet

local function StyleLinkPortal(a1)
    -- Line: 14
    -- upvalues: useStyleSheet (val), ReactRoblox (val), React (val)
    -- types: a1: table
    return ReactRoblox.createPortal(
        React.createElement(
            "StyleLink",
            {StyleSheet = useStyleSheet()}
        ),
        a1.overlay
    )
end

return {
    name = ChatUIPrimitives.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    storyRoots = {ChatUIPrimitives},
    mapStory = function(a1) -- Line: 31; upvalues: React (val), FoundationProvider (val), StyleLinkPortal (val)
        return function(a1_2)
            -- Line: 32
            -- upvalues: React (upval), FoundationProvider (upval), a1 (val), StyleLinkPortal (upval)
            local u6 = React.useRef(Instance.new("Frame"))
            local focus = a1_2 and a1_2.focus

            if focus ~= nil and u6.current.Parent ~= focus then
                u6.current.Parent = focus
            end

            React.useLayoutEffect(
                function() -- Line: 39; upvalues: u6 (val)
                    u6.current.Size = UDim2.fromScale(1, 1)
                    u6.current.BackgroundTransparency = 1
                end,
                {}
            )

            return React.createElement(
                FoundationProvider,
                {
                    colorMode = a1_2 and a1_2.theme,
                    device = a1_2 and a1_2.platform,
                    overlayGui = if focus == nil then nil else u6.current,
                },
                {
                    Child = React.createElement(a1, a1_2),
                    StyleLink = if focus == nil then
                        nil
                    else
                        React.createElement(
                            StyleLinkPortal,
                            {overlay = u6.current}
                        ),
                }
            )
        end
    end,
}