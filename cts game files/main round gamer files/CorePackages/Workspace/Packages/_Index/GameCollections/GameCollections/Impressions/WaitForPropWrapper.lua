-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.Impressions.WaitForPropWrapper
-- Decompile time: 3.01 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local React = require(Parent.React)
local usePrevious = require(Parent.RoactUtils).Hooks.usePrevious
local ArgCheck = require(Parent.ArgCheck)
local u22 = game:DefineFastFlag("LuaAppEnableWaitForPropWrapperAssert", false)

return function(a1)
    -- Line: 15
    -- upvalues: usePrevious (val), React (val), u22 (val), ArgCheck (val)
    -- types: a1: table
    local waitForProp = a1.waitForProp
    local maxUpdatesToDelay = a1.maxUpdatesToDelay
    local wrappedComponent = a1.wrappedComponent
    local v1 = usePrevious(waitForProp)
    local u10, u11 = React.useState(maxUpdatesToDelay)
    local u16 = false

    if v1 ~= nil then
        u16 = false

        if waitForProp == nil then
            u16 = false

            if maxUpdatesToDelay ~= nil then
                u16 = u10 < maxUpdatesToDelay
            end
        end
    end

    local v2 = {waitForProp, maxUpdatesToDelay, u10, u16}
    React.useEffect(
        function() -- Line: 27; upvalues: maxUpdatesToDelay (val), waitForProp (val), u16 (val), u11 (val), u10 (val)
            if not maxUpdatesToDelay or waitForProp ~= nil then
                return
            end

            if u16 then
                task.delay(
                    0,
                    function() -- Line: 38; upvalues: u11 (upval), maxUpdatesToDelay (upval)
                        u11(maxUpdatesToDelay)
                    end
                )
                return
            end

            if u10 and u10 > 0 then
                task.delay(
                    0,
                    function() -- Line: 43; upvalues: u11 (upval), u10 (upval)
                        u11(u10 - 1)
                    end
                )
            end
        end,
        v2
    )

    local v3 = true

    if waitForProp == nil and maxUpdatesToDelay ~= nil then
        if u16 then
            v3 = false
        elseif not u10 then
            if u22 then
                ArgCheck.assert(waitForProp, (("Missing data for prop for this game collection, after waiting %* updates"):format(maxUpdatesToDelay)))
            end
        elseif u10 > 0 then
            v3 = false
        elseif u22 then
            ArgCheck.assert(waitForProp, (("Missing data for prop for this game collection, after waiting %* updates"):format(maxUpdatesToDelay)))
        end
    end

    if v3 then
        return wrappedComponent
    end

    return nil
end