-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Components.createLazyComponent
-- Decompile time: 6.63 ms

local RoactUtils = script:FindFirstAncestor("RoactUtils")
local Parent = RoactUtils.Parent
local React = require(Parent.React)

require(RoactUtils.types)

local u17 = game:DefineFastFlag("LuaAppLazyComponentAsyncChunkLoad", false)

return function(a1) -- Line: 17; upvalues: React (val), u17 (val); types: a1: function
    local u4 = React.memo(function(a1_2)
        -- Line: 18
        -- upvalues: u17 (upval), React (upval), a1 (val)
        -- types: a1_2: userdata
        if not u17 then
            return React.createElement(
                React.useMemo(
                    a1,
                    {}
                ),
                a1_2
            )
        end

        local v1, u6 = React.useState({state = "idle"})

        if v1.state == "idle" then
            task.spawn(function() -- Line: 23; upvalues: u6 (val), a1 (upval)
                u6({state = "pending"})

                local success, err = pcall(a1)

                if success then
                    u6({state = "resolved", component = err})
                    return
                end

                u6({state = "failed", error = err})
            end)
            return nil
        end

        if v1.state == "failed" then
            error(v1.error, 0)
            return React.createElement(v1.component, a1_2)
        end

        if v1.state == "pending" then
            return nil
        end

        return React.createElement(v1.component, a1_2)
    end)
    return function(a1) -- Line: 45; upvalues: React (upval), u4 (val); types: a1: userdata
        return React.createElement(u4, a1)
    end
end