-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.utils.PromiseUtilities
-- Decompile time: 4.58 ms

local Parent = script:FindFirstAncestor("AppCommonLib").Parent
local Result = require(Parent.Result)
local Promise = require(Parent.Promise)

return {
    Batch = function(a1, a2) -- Line: 30; upvalues: Promise (val), Result (val); types: a2: function?
        assert(type(a1) == "table", "PromiseUtilities expects a list of Promises!")

        local u39 = 0

        for k, v in pairs(a1) do
            assert(Promise.is(v), "PromiseUtilities expects a list of Promises!")

            u39 = u39 + 1
        end

        return (Promise.new(function(a1_2, a2_2) -- Line: 40; upvalues: Result (upval), u39 (ref), a1 (val), a2 (val)
            local u2 = 0
            local u3 = {}

            local function promiseCompleted(a1, a2, a3)
                -- Line: 44
                -- upvalues: u3 (val), Result (upval), u2 (ref), u39 (upval), a1_2 (val)
                u3[a1] = (Result.new(a2, a3))
                u2 = u2 + 1

                if u2 == u39 then
                    a1_2(u3)
                end
            end

            if next(a1) == nil then
                a1_2(u3)
            end

            for k, v in pairs(a1) do
                v:andThen(
                    function(a1, ...)
                        -- Line: 58
                        -- upvalues: k (val), u3 (val), Result (upval), u2 (ref), u39 (upval), a1_2 (val)
                        if 0 < (select("#", ...)) then
                            warn("Promises in PromiseUtilities.Batch should not return tuple")
                        end

                        u3[k] = (Result.new(true, a1))
                        u2 = u2 + 1

                        if u2 == u39 then
                            a1_2(u3)
                        end
                    end,
                    function(a1)
                        -- Line: 63
                        -- upvalues: k (val), u3 (val), Result (upval), u2 (ref), u39 (upval), a1_2 (val), a2 (upval)
                        u3[k] = (Result.new(false, a1))
                        u2 = u2 + 1

                        if u2 == u39 then
                            a1_2(u3)
                        end

                        if a2 then
                            a2(a1)
                        end
                    end
                )
            end
        end))
    end,
    CountResults = function(a1) -- Line: 73
        local v1 = 0
        local v2 = 0

        for k, v in pairs(a1) do
            if not (v:unwrap()) then
                v2 = v2 + 1
            end

            v1 = v1 + 1
        end

        return {successCount = v1 - v2, failureCount = v2, totalCount = v1}
    end,
}