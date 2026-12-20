-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.AvatarRoute.AvatarRoute
-- Decompile time: 7.32 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceNavigation")).Parent
local t = require(Parent.t)
local RouteInfo = require(script.Parent.RouteInfo)

require(script.Parent.Types)

local u19 = {}
u19.__index = u19
u19.maxPreviousCount = 2
u19.Interface = t.strictInterface({
    current = RouteInfo.Interface,
    previousPages = t.optional(t.array(RouteInfo.Interface)),
    opaque = RouteInfo.Interface,
    isVisible = t.boolean,
    isOverlayVisible = t.boolean,
})

function u19.new(a1) -- Line: 40; upvalues: RouteInfo (val), u19 (val)
    local v1 = {}
    local current = a1.current or RouteInfo.EMPTY
    v1.current = current
    local previousPages = a1.previousPages or {}
    v1.previousPages = previousPages
    local opaque = a1.opaque or RouteInfo.EMPTY
    v1.opaque = opaque
    v1.isVisible = a1.isVisible or false
    v1.isOverlayVisible = a1.isOverlayVisible or false

    setmetatable(v1, u19)

    return v1
end

function u19.__tostring(a1) -- Line: 52
    local current = a1.current
    local opaque = a1.opaque
    local v1 = (("AvatarRoute[" .. (if not a1.isVisible then "Not Visible" else "Visible"))
        .. (if not a1.isOverlayVisible then "" else " *Overlay"))
        .. ", " .. tostring(current)

    if current.name ~= opaque.name then
        v1 = v1 .. ", opaque: " .. tostring(opaque)
    end

    return v1 .. "]"
end

function u19.__eq(a1, a2) -- Line: 67
    if a1 and a2 then
        if rawequal(a1, a2) then
            return true
        end

        local v1 = false

        if a1.isVisible == a2.isVisible then
            v1 = false

            if a1.isOverlayVisible == a2.isOverlayVisible then
                v1 = false

                if a1.current == a2.current then
                    v1 = a1.opaque == a2.opaque
                end
            end
        end

        return v1
    end

    return false
end

return u19