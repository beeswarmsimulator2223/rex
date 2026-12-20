-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioWidgets.useWidgetRef
-- Decompile time: 3.16 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local useEffect = React.useEffect
local useRef = React.useRef
local StudioUri = require(Foundation.Utility.Plugin.StudioUri)
local useWidgetsContext = require(script.Parent.useWidgetsContext)

return function(a1, a2) -- Line: 13; upvalues: useWidgetsContext (val), useRef (val), StudioUri (val), useEffect (val)
    local u3 = useWidgetsContext()
    local v1 = useRef(nil)
    local u7 = a2 or v1
    local v2 = {
        StudioUri.toString(a1),
        u7.current,
        a1,
        u3.register,
        u3.deregister,
    }

    useEffect(
        function() -- Line: 20; upvalues: u7 (val), a1 (val), u3 (val)
            local current = u7.current

            if not current then
                return
            end

            if a1 and typeof(current) == "Instance" then
                u3.register(a1, current)
                return function() -- Line: 27; upvalues: u3 (upval), a1 (upval), current (val)
                    u3.deregister(a1, current)
                end
            end

            return nil
        end,
        v2
    )

    return u7
end