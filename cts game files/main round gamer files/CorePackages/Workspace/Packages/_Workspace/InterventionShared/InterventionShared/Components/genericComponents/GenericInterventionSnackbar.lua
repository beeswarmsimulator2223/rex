-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Components.genericComponents.GenericInterventionSnackbar
-- Decompile time: 1.59 ms

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local React = require(Parent.React)
local useEffect = React.useEffect
local LuauPolyfill = require(Parent.LuauPolyfill)
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local Snackbar_DEPRECATED = (require(Parent.Foundation)).Snackbar_DEPRECATED
local u24 = game:DefineFastInt("GenericInterventionSnackbarAutoDismissDelaySeconds", 4)

return React.memo(function(a1)
    -- Line: 27
    -- upvalues: useEffect (val), u24 (val), setTimeout (val), clearTimeout (val), React (val)
    -- upvalues: Snackbar_DEPRECATED (val)
    -- types: a1: table
    local v1 = {a1.onDismiss, a1.autoDismissDelaySeconds}
    useEffect(
        function() -- Line: 28; upvalues: a1 (val), u24 (upval), setTimeout (upval), clearTimeout (upval)
            local autoDismissDelaySeconds = a1.autoDismissDelaySeconds or u24
            local u9 = setTimeout(
                function() -- Line: 32; upvalues: a1 (upval)
                    a1.onDismiss()
                end,
                autoDismissDelaySeconds * 1000
            )

            return function() -- Line: 36; upvalues: u9 (ref), clearTimeout (upval)
                if u9 then
                    clearTimeout(u9)
                end
            end
        end,
        v1
    )

    return (React.createElement(
        Snackbar_DEPRECATED,
        {
            title = a1.titleText,
            icon = a1.iconName,
            Position = UDim2.new(0.5, 0, 0, 0),
            AnchorPoint = Vector2.new(0.5, 0),
        }
    ))
end)