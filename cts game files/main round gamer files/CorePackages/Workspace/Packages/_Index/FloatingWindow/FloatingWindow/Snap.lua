-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FloatingWindow.FloatingWindow.Snap
-- Decompile time: 2.45 ms

local Behaviors = require(script.Parent.Behaviors)
require(script.Parent.Corner)

local Geometry = require(script.Parent.Geometry)
require(script.Parent.Stash)

local function freeSpot(a1, a2) -- Line: 16; upvalues: Geometry (val); types: a1: userdata, a2: userdata
    return {center = a1, normalizedPosition = Geometry.normalizedCenter(a1, a2)}
end

local function cornerSpot(a1, a2, a3) -- Line: 23; upvalues: Geometry (val); types: a2: userdata, a3: userdata
    return {
        center = Geometry.cornerTarget(a2, a3, a1),
        corner = a1,
        normalizedPosition = Geometry.normalizedCornerPosition(a1),
    }
end

local function cornerFor(a1) -- Line: 31; upvalues: Geometry (val)
    return a1.dock.corner or Geometry.nearestCorner(a1.center, a1.boundsSize)
end

local v1 = {}
v1[Behaviors.Contained] = {
    animateRelease = false,
    release = function(a1) -- Line: 38; upvalues: Geometry (val)
        local v1 = Geometry.clampCenter(a1.center, a1.boundsSize, a1.windowSize)
        return {
            center = v1,
            normalizedPosition = Geometry.normalizedCenter(v1, a1.boundsSize),
        }
    end,
    rest = function(a1) -- Line: 41; upvalues: Geometry (val)
        local v1 = Geometry.clampCenter(a1.desiredCenter, a1.boundsSize, a1.windowSize)
        return {
            center = v1,
            normalizedPosition = Geometry.normalizedCenter(v1, a1.boundsSize),
        }
    end,
}
v1[Behaviors.CornerDock] = {
    animateRelease = true,
    release = function(a1) -- Line: 50; upvalues: Geometry (val)
        local v1 = Geometry.fixedAxisCorner(a1.center, a1.boundsSize, a1.windowSize, a1.dock.corner or Geometry.nearestCorner(a1.center, a1.boundsSize))
        return {
            center = Geometry.cornerTarget(a1.boundsSize, a1.windowSize, v1),
            corner = v1,
            normalizedPosition = Geometry.normalizedCornerPosition(v1),
        }
    end,
    rest = function(a1) -- Line: 55; upvalues: Geometry (val)
        local corner = a1.dock.corner
            or Geometry.nearestCorner(a1.center, a1.boundsSize)
        return {
            center = Geometry.cornerTarget(a1.boundsSize, a1.windowSize, corner),
            corner = corner,
            normalizedPosition = Geometry.normalizedCornerPosition(corner),
        }
    end,
}

return v1