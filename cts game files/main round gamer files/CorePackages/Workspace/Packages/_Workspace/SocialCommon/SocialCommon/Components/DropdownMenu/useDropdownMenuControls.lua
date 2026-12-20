-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.DropdownMenu.useDropdownMenuControls
-- Decompile time: 2.19 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local React = require(Parent.React)
local useToggleState = (require(Parent.ReactUtils)).useToggleState

require(Parent.Foundation)

return function(a1) -- Line: 29; upvalues: useToggleState (val), React (val); types: a1: table
    local v1 = useToggleState(false)
    local enabled = v1.enabled
    local enable = v1.enable
    local disable = v1.disable
    local v2 = {enabled, enable, disable}
    local v3 = React.useCallback(
        function() -- Line: 37; upvalues: enabled (val), disable (val), enable (val)
            if enabled then
                disable()
                return
            end

            enable()
        end,
        v2
    )
    local v4 = v1.toggle or v3
    v2 = React.useRef(nil)
    local v5 = React.useMemo(
        function() -- Line: 48; upvalues: a1 (val)
            local v1 = {}

            for i, j in a1.menuItems do
                if j then
                    table.insert(v1, j)
                end
            end

            return v1
        end,
        a1.menuItems
    )

    return {
        isOpen = enabled,
        open = enable,
        close = disable,
        toggle = v4,
        anchorRef = v2,
        items = v5,
        iconVisible = #v5 > 0,
    }
end