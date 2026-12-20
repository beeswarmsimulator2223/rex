-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.useCollectionImpressionsSignal
-- Decompile time: 1.16 ms

local Parent = script:FindFirstAncestor("CollectionViews").Parent
local React = require(Parent.React)
local Signal = (require(Parent.AppCommonLib)).Signal

return function(a1) -- Line: 18; upvalues: React (val), Signal (val)
    local v1 = React.useRef(nil)

    if v1.current == nil then
        v1.current = Signal.new()
    end

    local current = v1.current
    local v2 = {a1, current}

    React.useEffect(
        function() -- Line: 25; upvalues: current (val), a1 (val)
            current:fire()

            local u11 = nil

            if a1 then
                u11 = a1:connect(function() -- Line: 34; upvalues: current (upval)
                    current:fire()
                end)
            end

            return function() -- Line: 39; upvalues: u11 (ref)
                if u11 then
                    u11:disconnect()
                end
            end
        end,
        v2
    )

    v2 = {current}

    return current,
        (React.useCallback(
            function() -- Line: 46; upvalues: current (val)
                current:fire()
            end,
            v2
        ))
end