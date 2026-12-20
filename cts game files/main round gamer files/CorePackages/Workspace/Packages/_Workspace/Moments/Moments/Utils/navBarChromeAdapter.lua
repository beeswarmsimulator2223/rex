-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Utils.navBarChromeAdapter
-- Decompile time: 1.15 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local AppNavBar = require(Parent.AppNavBar)

return function(a1) -- Line: 55; upvalues: AppNavBar (val); types: a1: table?
    local v1 = a1 or {}
    local visibilityControl = v1.visibilityControl

    if not visibilityControl then
        visibilityControl = AppNavBar.VisibilityControl
    end

    local u13 = (v1.isScrollAwayEnabled or AppNavBar.getScrollAwayEnabled)()

    return {
        isEnabled = u13,
        setVisible = function(a1) -- Line: 66; upvalues: u13 (val), visibilityControl (val); types: a1: boolean
            if not u13 then
                return
            end

            if a1 then
                visibilityControl.show()
                return
            end

            visibilityControl.hide()
        end,
        dispose = function() -- Line: 77; upvalues: u13 (val), visibilityControl (val)
            if not u13 then
                return
            end

            visibilityControl.show()
        end,
        followDrag = function(a1) -- Line: 84; upvalues: visibilityControl (val), u13 (val); types: a1: number
            local onTouchMoved = visibilityControl.onTouchMoved

            if u13 and onTouchMoved ~= nil then
                onTouchMoved(a1)
            end
        end,
    }
end