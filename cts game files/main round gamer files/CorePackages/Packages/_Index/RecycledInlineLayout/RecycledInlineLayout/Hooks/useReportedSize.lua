-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Hooks.useReportedSize
-- Decompile time: 2.38 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local ReportSizeContext = require(RecycledInlineLayout.Adapter.ReportSizeContext)
local Reactive = require(RecycledInlineLayout.Utils.Reactive)
local u20 = false

return function(a1)
    -- Line: 19
    -- upvalues: React (val), ReportSizeContext (val), u20 (ref), Reactive (val), Signals (val)
    local u5 = React.useContext(ReportSizeContext) or nil
    React.useLayoutEffect(function() -- Line: 25; upvalues: u5 (val), u20 (upval), Reactive (upval), a1 (val)
        if u5 == nil then
            if not u20 then
                u20 = true
                warn("useReportedSize does nothing outside an Atomic Leaf's view (a Leaf without split)")
            end

            return
        end

        local v1 = Reactive.peek(a1)

        if v1 ~= nil then
            u5(v1)
        end
    end)

    local v1 = {u5, a1}
    React.useLayoutEffect(
        function() -- Line: 39; upvalues: u5 (val), a1 (val), Reactive (upval), React (upval), Signals (upval)
            if u5 == nil then
                return nil
            end

            local u3 = a1

            if Reactive.isBinding(u3) then
                return React.__subscribeToBinding(
                    u3,
                    function(a1) -- Line: 43; upvalues: u5 (upval); types: a1: userdata?
                        if a1 ~= nil then
                            u5(a1)
                        end
                    end
                )
            end

            if Reactive.isSignal(u3) then
                return Signals.createEffect(function(a1) -- Line: 52; upvalues: u3 (val), u5 (upval)
                    local v1 = u3(a1)

                    if v1 ~= nil then
                        u5(v1)
                    end
                end)
            end

            return nil
        end,
        v1
    )
end