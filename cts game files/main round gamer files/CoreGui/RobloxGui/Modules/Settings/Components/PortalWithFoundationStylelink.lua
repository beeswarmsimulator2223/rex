-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.PortalWithFoundationStylelink
-- Decompile time: 1.06 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local View = Foundation.View
local useStyleSheet = Foundation.Hooks.useStyleSheet

return function(a1)
    -- Line: 16
    -- upvalues: useStyleSheet (val), Cryo (val), React (val), ReactRoblox (val), View (val)
    -- types: a1: table
    return ReactRoblox.createPortal(
        React.createElement(
            View,
            {tag = "auto-xy"},
            (Cryo.Dictionary.join(
                {
                    StyleLink = React.createElement(
                        "StyleLink",
                        {StyleSheet = useStyleSheet()}
                    ),
                },
                a1.children
            ))
        ),
        a1.parent
    )
end