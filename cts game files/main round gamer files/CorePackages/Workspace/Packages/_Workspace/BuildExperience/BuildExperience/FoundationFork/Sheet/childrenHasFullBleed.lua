-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.childrenHasFullBleed
-- Decompile time: 2.53 ms

local Parent = (game:GetService("CorePackages")).Packages._Index.Foundation.Foundation.Parent
local React = require(Parent.React)
local FullBleed = require(script.Parent.FullBleed)

local function getElementType(a1) -- Line: 8
    if type(a1) ~= "table" then
        return nil
    end

    return a1.type
end

return function(a1) -- Line: 15; upvalues: React (val), FullBleed (val)
    local u1 = false
    React.Children.forEach(
        a1,
        function(a1) -- Line: 17; upvalues: FullBleed (upval), u1 (ref)
            if (if type(a1) == "table" then a1.type else nil) == FullBleed then
                u1 = true
            end
        end
    )

    return u1
end