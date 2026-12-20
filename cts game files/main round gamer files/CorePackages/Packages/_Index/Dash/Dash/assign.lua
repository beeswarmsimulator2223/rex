-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.assign
-- Decompile time: 1.16 ms

local Parent = script.Parent
local None = require(Parent.None)

require(Parent.Types)

local forEach = require(Parent.forEach)
local forEachArgs = require(Parent.forEachArgs)

return function(a1, ...) -- Line: 54; upvalues: forEachArgs (val), None (val), forEach (val); types: a1: table
    forEachArgs(
        function(a1_2) -- Line: 56; upvalues: None (upval), forEach (upval), a1 (val); types: a1_2: table?
            if a1_2 ~= nil and a1_2 ~= None then
                forEach(
                    a1_2,
                    function(a1_2, a2) -- Line: 62; upvalues: None (upval), a1 (upval)
                        if a1_2 == None then
                            a1[a2] = nil
                            return
                        end

                        a1[a2] = a1_2
                    end
                )
            end
        end,
        ...
    )
    return a1
end