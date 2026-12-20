-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.1.0"].Motion.AnimatePresence.utils
-- Decompile time: 1.94 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)

return {
    getChildKey = function(a1) -- Line: 28
        if a1 == nil or type(a1) ~= "table" then
            return nil
        end

        if a1.key ~= nil then
            return a1.key
        end

        if a1.props and a1.props.key ~= nil then
            return a1.props.key
        end

        return nil
    end,
    onlyElements = function(a1) -- Line: 65; upvalues: React (val)
        local u1 = {}
        React.Children.forEach(
            a1,
            function(a1) -- Line: 68; upvalues: React (upval), u1 (val)
                if React.isValidElement(a1) then
                    table.insert(u1, a1)
                end
            end
        )

        return u1
    end,
    useIdFallback = function() -- Line: 53
        local v1 = tostring((math.random(1000000)))

        if v1 == nil then
            return "id-" .. v1
        end

        return v1
    end,
}