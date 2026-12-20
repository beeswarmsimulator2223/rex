-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.LoadingState
-- Decompile time: 1.30 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Loading = Foundation.Loading
local IconSize = Foundation.Enums.IconSize
local useLegacyAndTransparencyAwarePanelStyle = require(Parent_2.Hooks.useLegacyAndTransparencyAwarePanelStyle)

return React.memo(function(a1)
    -- Line: 19
    -- upvalues: useLegacyAndTransparencyAwarePanelStyle (val), React (val), View (val), Loading (val), IconSize (val)
    -- types: a1: table
    local v1 = useLegacyAndTransparencyAwarePanelStyle(a1.useLegacyPanelStyling)
    return React.createElement(
        View,
        {
            tag = v1.panelTag,
            LayoutOrder = a1.layoutOrder,
            backgroundStyle = v1.backgroundStyle,
        },
        {
            Spinner = React.createElement(
                Loading,
                {size = IconSize.XLarge}
            ),
        }
    )
end)