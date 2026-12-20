-- Script path: game:GetService("CorePackages").Packages._Index.CollisionMatchers2D.CollisionMatchers2D.Jest
-- Decompile time: 3.87 ms

local function makeJestCompatible(a1) -- Line: 1
    return function(a1_2, ...) -- Line: 2; upvalues: a1 (val)
        local u3 = a1(...)
        return {
            pass = u3.pass,
            message = function() -- Line: 7; upvalues: u3 (val)
                return u3.message
            end,
        }
    end
end

local v1 = {}
local above = require(script.Parent.above)

function v1.toBeAbove(a1, ...) -- Line: 2; upvalues: above (val)
    local u3 = above(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local alignedHorizontally = require(script.Parent.alignedHorizontally)

function v1.toBeAlignedHorizontally(a1, ...) -- Line: 2; upvalues: alignedHorizontally (val)
    local u3 = alignedHorizontally(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local alignedVertically = require(script.Parent.alignedVertically)

function v1.toBeAlignedVertically(a1, ...) -- Line: 2; upvalues: alignedVertically (val)
    local u3 = alignedVertically(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local below = require(script.Parent.below)

function v1.toBeBelow(a1, ...) -- Line: 2; upvalues: below (val)
    local u3 = below(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local inside = require(script.Parent.inside)

function v1.toBeInside(a1, ...) -- Line: 2; upvalues: inside (val)
    local u3 = inside(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local insideAbove = require(script.Parent.insideAbove)

function v1.toBeInsideAbove(a1, ...) -- Line: 2; upvalues: insideAbove (val)
    local u3 = insideAbove(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local insideBelow = require(script.Parent.insideBelow)

function v1.toBeInsideBelow(a1, ...) -- Line: 2; upvalues: insideBelow (val)
    local u3 = insideBelow(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local insideLeftOf = require(script.Parent.insideLeftOf)

function v1.toBeInsideLeftOf(a1, ...) -- Line: 2; upvalues: insideLeftOf (val)
    local u3 = insideLeftOf(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local insideRightOf = require(script.Parent.insideRightOf)

function v1.toBeInsideRightOf(a1, ...) -- Line: 2; upvalues: insideRightOf (val)
    local u3 = insideRightOf(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local leftOf = require(script.Parent.leftOf)

function v1.toBeLeftOf(a1, ...) -- Line: 2; upvalues: leftOf (val)
    local u3 = leftOf(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local rightOf = require(script.Parent.rightOf)

function v1.toBeRightOf(a1, ...) -- Line: 2; upvalues: rightOf (val)
    local u3 = rightOf(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

local intersect = require(script.Parent.intersect)

function v1.toIntersect(a1, ...) -- Line: 2; upvalues: intersect (val)
    local u3 = intersect(...)
    return {
        pass = u3.pass,
        message = function() -- Line: 7; upvalues: u3 (val)
            return u3.message
        end,
    }
end

return v1