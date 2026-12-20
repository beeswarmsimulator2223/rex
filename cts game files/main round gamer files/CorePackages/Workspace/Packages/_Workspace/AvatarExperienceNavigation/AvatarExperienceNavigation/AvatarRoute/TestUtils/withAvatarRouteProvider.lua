-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.AvatarRoute.TestUtils.withAvatarRouteProvider
-- Decompile time: 9.14 ms

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local Parent = AvatarExperienceNavigation.Parent
local React = require(Parent.React)

require(AvatarExperienceNavigation.AvatarRoute.Types)

local AvatarScreen = require(AvatarExperienceNavigation.Enums.AvatarScreen)
local AvatarRouteContext = require(AvatarExperienceNavigation.AvatarRoute.Context.AvatarRouteContext)
local AvatarRoute = require(AvatarExperienceNavigation.AvatarRoute.AvatarRoute)

local function avatarRouteFromString(a1) -- Line: 17; upvalues: AvatarRoute (val); types: a1: string
    local v1 = {name = a1, key = a1, params = {}}
    return AvatarRoute.new({
        isVisible = true,
        isOverlayVisible = false,
        current = v1,
        previousPages = {v1},
        opaque = v1,
    })
end

local function avatarRouteFromTable(a1) -- Line: 32; upvalues: AvatarScreen (val), AvatarRoute (val)
    local v1 = a1 or {}
    local current = v1.current or {}
    local previous = v1.previous or {}
    local opaque = v1.opaque or {}
    local name = current.name or AvatarScreen.None
    local name_2 = previous.name or AvatarScreen.None
    local name_3 = opaque.name or AvatarScreen.None
    local new = AvatarRoute.new
    local v2 = {}
    local v3 = {name = name, key = current.key or name}
    local params = current.params or {}
    v3.params = params
    v2.current = v3
    v3 = {}
    local v4 = {name = name_2, key = previous.key or name_2}
    local params_2 = previous.params or {}
    v4.params = params_2
    v3[1] = v4
    v2.previousPages = v3
    v3 = {name = name_3, key = opaque.key or name_3}
    local params_3 = opaque.params or {}
    v3.params = params_3
    v2.opaque = v3
    v2.isVisible = v1.isVisible ~= false
    v2.isOverlayVisible = v1.isOverlayVisible == true

    return new(v2)
end

return function(a1, a2)
    -- Line: 72
    -- upvalues: avatarRouteFromString (val), avatarRouteFromTable (val), React (val), AvatarRouteContext (val)
    local u10 = if type(a2) ~= "string" then
        avatarRouteFromTable(a2)
    else
        avatarRouteFromString(a2)
    return React.forwardRef(function(a1_2, a2)
        -- Line: 77
        -- upvalues: React (upval), AvatarRouteContext (upval), u10 (val), a1 (val)
        local v1 = table.clone(a1_2)
        v1.ref = a2

        return React.createElement(
            AvatarRouteContext.Provider,
            {value = u10},
            {component = React.createElement(a1, v1)}
        )
    end)
end