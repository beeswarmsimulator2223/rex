-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useFocusNavigableSurfaceRegistryConnection
-- Decompile time: 2.09 ms

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent
local React = require(Parent.React)
local FocusNavigableSurfaceRegistry = require(FocusNavigationUtils.FocusNavigableSurfaceRegistry)
local useRegisterFocusNavigableSurface = FocusNavigableSurfaceRegistry.useRegisterFocusNavigableSurface
local useDeRegisterFocusNavigableSurface = FocusNavigableSurfaceRegistry.useDeRegisterFocusNavigableSurface

require(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum)

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: useRegisterFocusNavigableSurface (val), useDeRegisterFocusNavigableSurface (val), React (val)
    -- types: a1: userdata?, a3: boolean?
    local u4 = useRegisterFocusNavigableSurface()
    local u6 = useDeRegisterFocusNavigableSurface()
    local u9 = false

    if a1 ~= nil then
        u9 = if a3 ~= nil then a3 else true
    end

    local v1 = {u9, a2, a1}
    React.useEffect(
        function() -- Line: 26; upvalues: u9 (val), u4 (val), a2 (val), a1 (val), u6 (val)
            if not u9 then
                u6(a2, a1)
            else
                u4(a2, a1)
            end

            return function() -- Line: 33; upvalues: u6 (upval), a2 (upval), a1 (upval)
                u6(a2, a1)
            end
        end,
        v1
    )
end