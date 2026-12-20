-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.getScreenForRouteName
-- Decompile time: 2.64 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local invariant = require(Parent_2.utils.invariant)
local isValidScreenComponent = require(Parent_2.utils.isValidScreenComponent)

return function(a1, a2)
    -- Line: 12
    -- upvalues: Array (val), Object (val), invariant (val), isValidScreenComponent (val)
    local v1 = a1[a2]

    if v1 == nil then
        error(
            ("There is no route defined for key %s.\nMust be one of: %s"):format(
                a2,
                (table.concat(
                    Array.map(
                        Object.keys(a1),
                        function(a1) -- Line: 16
                            return ("'%s'"):format(a1)
                        end
                    ),
                    ","
                ))
            ),
            2
        )
    end

    if type(v1) == "table" then
        if v1.screen ~= nil then
            invariant(isValidScreenComponent(v1.screen), "screen for key '%s' must be a valid Roact component.", a2)
            return v1.screen
        end

        if type(v1.getScreen) == "function" then
            local v2 = v1.getScreen()
            invariant(isValidScreenComponent(v2), "The getScreen defined for route '%s' didn't return a valid screen or navigator.\n\nPlease pass it like this:\n%s = {\n    getScreen: function() return MyScreen end\n}", a2, a2)

            return v2
        end
    end

    invariant(isValidScreenComponent(v1), "Value for key '%s' must be a route config table or a valid Roact component.", a2)

    return v1
end