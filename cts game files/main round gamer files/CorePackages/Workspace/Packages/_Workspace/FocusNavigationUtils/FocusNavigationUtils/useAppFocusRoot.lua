-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useAppFocusRoot
-- Decompile time: 2.36 ms

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent

require(Parent.ReactFocusNavigation)

local Cryo = require(Parent.Cryo)
local Navigation = require(Parent.Navigation)
local useFocusRoot = require(FocusNavigationUtils.useFocusRoot)
local useDefaultAppEventHandlers = require(FocusNavigationUtils.useDefaultAppEventHandlers)
local FocusNavigationDefaultEventMap = require(FocusNavigationUtils.FocusNavigationDefaultEventMap)
local u24 = {}

return function(a1)
    -- Line: 23
    -- upvalues: u24 (val), Navigation (val), useDefaultAppEventHandlers (val), Cryo (val)
    -- upvalues: FocusNavigationDefaultEventMap (val), useFocusRoot (val)
    local customEventHandlers = a1.customEventHandlers or u24
    local customEventMap = a1.customEventMap or u24
    local v1 = Navigation.useNavigationFocus()

    return useFocusRoot(
        (Cryo.Dictionary.union(
            a1,
            {
                customEventHandlers = Cryo.None,
                eventHandlers = Cryo.Dictionary.union(useDefaultAppEventHandlers(), customEventHandlers),
                eventMap = Cryo.Dictionary.union(FocusNavigationDefaultEventMap, customEventMap),
                isFocusable = (if a1.isFocusable ~= nil then a1.isFocusable else true)
                    and (if v1 ~= nil then v1 else true),
                isAutoFocusRoot = if a1.isAutoFocusRoot ~= nil then a1.isAutoFocusRoot else false,
            }
        ))
    )
end