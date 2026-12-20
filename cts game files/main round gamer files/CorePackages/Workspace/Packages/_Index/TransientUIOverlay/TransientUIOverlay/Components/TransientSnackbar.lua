-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TransientUIOverlay.TransientUIOverlay.Components.TransientSnackbar
-- Decompile time: 4.03 ms

local TransientUIOverlay = script:FindFirstAncestor("TransientUIOverlay")
local Parent = TransientUIOverlay.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FoundationProvider = Foundation.FoundationProvider
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local View = Foundation.View
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

require(TransientUIOverlay.Types)

return function(a1)
    -- Line: 20
    -- upvalues: useTokens (val), usePreferences (val), React (val), Snackbar_DEPRECATED (val), View (val)
    -- upvalues: FoundationProvider (val)
    local v1
    local v2 = useTokens()
    local v3 = usePreferences()
    local createElement = React.createElement
    local v4 = {LayoutOrder = 1, testId = "transient-snackbar", title = a1.title, icon = a1.icon}

    if not a1.actionText then
        v1 = nil
    else
        v1 = {text = a1.actionText}
        local onAction = a1.onAction
            or function() -- Line: 30
            end
        v1.onActivated = onAction
    end

    v4.action = v1
    local v5 = createElement(Snackbar_DEPRECATED, v4)
    local v6 = React.createElement(
        View,
        {
            tag = "anchor-bottom-center auto-xy",
            testId = "transient-snackbar-anchor",
            Position = UDim2.new(0.5, 0, 1, -v2.Padding.XLarge),
        },
        {Snackbar = v5}
    )

    if a1.colorMode ~= nil then
        return (React.createElement(
            "Folder",
            nil,
            {
                Provider = React.createElement(
                    FoundationProvider,
                    {
                        colorMode = a1.colorMode,
                        device = a1.device,
                        preferences = {
                            preferredTextSize = v3.preferredTextSize,
                            preferredTransparency = v3.preferredTransparency,
                            reducedMotion = v3.reducedMotion,
                        },
                    },
                    {Anchor = v6}
                ),
            }
        ))
    end

    return v6
end