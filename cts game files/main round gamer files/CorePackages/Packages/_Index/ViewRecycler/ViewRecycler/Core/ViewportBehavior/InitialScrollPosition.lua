-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.ViewportBehavior.InitialScrollPosition
-- Decompile time: 1.81 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local ScrollAlignment = require(ViewRecycler.Core.Enums.ScrollAlignment)

local function getInitialOffset(a1, a2, a3)
    -- Line: 14
    -- upvalues: ScrollAlignment (val)
    -- types: a1: number, a3: function
    if a2 ~= nil and a2 ~= ScrollAlignment.Start and a1 ~= 0 then
        return a3(a1, a2)
    end

    return nil
end

return function() -- Line: 21; upvalues: ScrollAlignment (val)
    local u0 = false
    return {
        onDataSourceChange = function(a1, a2, a3) -- Line: 25; upvalues: u0 (ref), ScrollAlignment (upval)
            local v1

            if u0 then
                return nil
            end

            if (if a2 == nil then
                nil
            else
                if a2 == ScrollAlignment.Start then
                    nil
                else
                    if a1 ~= 0 then a3(a1, a2) else nil)
                ~= nil then
                u0 = true
            end

            return v1
        end,
        onDataSourceReplaced = function(a1, a2, a3) -- Line: 36; upvalues: u0 (ref), ScrollAlignment (upval)
            u0 = true
            return (if a2 == nil then
                nil
            else
                if a2 == ScrollAlignment.Start then
                    nil
                else
                    if a1 ~= 0 then a3(a1, a2) else nil)
                or 0
        end,
        onViewportChanged = function(a1, a2, a3) -- Line: 41; upvalues: u0 (ref), ScrollAlignment (upval)
            local v1

            if u0 then
                return nil
            end

            if (if a2 == nil then
                    nil
                else
                    if a2 == ScrollAlignment.Start then
                        nil
                    else
                        if a1 ~= 0 then a3(a1, a2) else nil)
                    ~= nil
                or a2 == nil
                or a2 == ScrollAlignment.Start then
                u0 = true
            end

            return v1
        end,
    }
end