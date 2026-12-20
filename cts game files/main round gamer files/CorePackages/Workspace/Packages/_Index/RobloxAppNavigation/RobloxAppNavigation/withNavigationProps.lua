-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppNavigation.RobloxAppNavigation.withNavigationProps
-- Decompile time: 0.79 ms

local Parent = script:FindFirstAncestor("RobloxAppNavigation").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useNavigationProps = require(script.Parent.useNavigationProps)

require(script.Parent.types)

return function(a1) -- Line: 12; upvalues: React (val), Cryo (val), useNavigationProps (val)
    return function(a1_2) -- Line: 13; upvalues: React (upval), Cryo (upval), useNavigationProps (upval), a1 (val)
        return function(a1_3)
            -- Line: 14
            -- upvalues: React (upval), a1_2 (val), Cryo (upval), useNavigationProps (upval), a1 (upval)
            -- types: a1_3: userdata
            return React.createElement(a1_2, Cryo.Dictionary.join(a1_3, useNavigationProps(a1)))
        end
    end
end