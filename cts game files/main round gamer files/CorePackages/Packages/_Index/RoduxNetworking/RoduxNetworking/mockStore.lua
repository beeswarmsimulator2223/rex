-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.mockStore
-- Decompile time: 1.08 ms

return {
    config = function(a1) -- Line: 7; types: a1: table?
        local v1 = a1 or {}
        local state = v1.state

        if not state then
            state = {}
        end

        local v2 = {}
        local dispatch = v1.dispatch
            or function(a1, a2) -- Line: 12
                if type(a2) == "function" then
                    a2(a1)
                end
            end
        v2.dispatch = dispatch

        function v2.getState() -- Line: 18; upvalues: state (ref)
            return state
        end

        function v2.setState(a1, a2) -- Line: 22; upvalues: state (ref)
            state = a2
        end

        return v2
    end,
}