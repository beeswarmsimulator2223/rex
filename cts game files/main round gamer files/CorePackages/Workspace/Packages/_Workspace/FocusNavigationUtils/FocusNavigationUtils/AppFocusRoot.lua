-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.AppFocusRoot
-- Decompile time: 2.96 ms

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local Cryo = require(Parent.Cryo)
local Navigation = require(Parent.Navigation)
local useAppFocusRoot = require(script.Parent.useAppFocusRoot)
local BaseFocusRoot = require(FocusNavigationUtils.BaseFocusRoot)
local FFlagFocusRootUseHooks = require(script.Parent.FFlagFocusRootUseHooks)
local FocusRoot = require(FocusNavigationUtils.FocusRoot)
local useDefaultAppEventHandlers = require(FocusNavigationUtils.useDefaultAppEventHandlers)
local FocusNavigationDefaultEventMap = require(FocusNavigationUtils.FocusNavigationDefaultEventMap)
local u40 = {}

return function(a1)
    -- Line: 26
    -- upvalues: FFlagFocusRootUseHooks (val), useAppFocusRoot (val), React (val), BaseFocusRoot (val), u40 (val)
    -- upvalues: Navigation (val), useDefaultAppEventHandlers (val), Cryo (val), FocusNavigationDefaultEventMap (val)
    -- upvalues: FocusRoot (val)
    if FFlagFocusRootUseHooks then
        return React.createElement(
            BaseFocusRoot,
            {
                ref = useAppFocusRoot(a1),
                isIsolated = a1.isIsolated,
                frameProps = a1.frameProps,
            },
            a1.children
        )
    end

    local customEventHandlers = a1.customEventHandlers or u40
    local customEventMap = a1.customEventMap or u40
    local v1 = Navigation.useNavigationFocus()

    return React.createElement(
        FocusRoot,
        Cryo.Dictionary.union(
            a1,
            {
                customEventHandlers = Cryo.None,
                eventHandlers = Cryo.Dictionary.union(useDefaultAppEventHandlers(), customEventHandlers),
                eventMap = Cryo.Dictionary.union(FocusNavigationDefaultEventMap, customEventMap),
                isFocusable = (if a1.isFocusable ~= nil then a1.isFocusable else true)
                    and (if v1 ~= nil then v1 else true),
                isAutoFocusRoot = if a1.isAutoFocusRoot ~= nil then a1.isAutoFocusRoot else false,
            }
        ),
        a1.children
    )
end