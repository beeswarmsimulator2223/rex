-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.withMappedNavigationParams
-- Decompile time: 1.98 ms

local Parent = script:FindFirstAncestor("AvatarExperienceNavigation").Parent
local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local ArgCheck = require(Parent.ArgCheck)
local ReactIs = require(Parent.ReactIs)

return function(a1, a2) -- Line: 12; upvalues: ArgCheck (val), ReactIs (val), Roact (val), Cryo (val)
    ArgCheck.assert(ReactIs.isValidElementType(a1), "withMappedNavigationParams must be called with a Roact component (stateful or functional)")

    local u11 = a2

    if not u11 then
        u11 = {}
    end

    if u11.forwardRef == nil then
        u11.forwardRef = true
    end

    return function(a1_2) -- Line: 23; upvalues: Roact (upval), a1 (val), Cryo (upval), u11 (val)
        local params = a1_2.navigation.state.params or {}
        local createElement = Roact.createElement
        local join = Cryo.Dictionary.join
        local v1 = {}
        local Ref = Roact.Ref
        local None = u11.forwardRef and a1_2[Roact.Ref] or Cryo.None
        v1[Ref] = None

        return createElement(a1, join(a1_2, params, v1))
    end
end