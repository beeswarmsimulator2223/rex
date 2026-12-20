-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.PerformFetch
-- Decompile time: 9.65 ms

local Http = script:FindFirstAncestor("Http")
local Parent = Http.Parent
local Result = require(Parent.Result)
local Promise = require(Parent.Promise)
local PromiseUtilities = require(Parent.AppCommonLib).Utils.PromiseUtilities
local RetrievalStatus = require(Http.Enum).RetrievalStatus
local BatchUpdateFetchingStatus = (require(Http.Actions)).BatchUpdateFetchingStatus
local u25 = {}
local u26 = {}

function u25.ClearOutstandingPromiseStatus() -- Line: 37; upvalues: u26 (ref)
    u26 = {}
end

local function singleFetchKeymapper(a1) -- Line: 41
    return a1
end

function u25.GetStatus(a1, a2) -- Line: 50; upvalues: RetrievalStatus (val)
    assert(typeof(a1) == "table")
    assert(typeof(a2) == "string")
    assert(#a2 > 0)

    return a1.FetchingStatus[a2] or RetrievalStatus.NotStarted
end

function u25.Single(a1, a2) -- Line: 81; upvalues: u25 (val), singleFetchKeymapper (val), Promise (val), Result (val)
    assert(typeof(a1) == "string")
    assert(typeof(a2) == "function")
    assert(#a1 > 0)

    return function(a1_2)
        -- Line: 86
        -- upvalues: u25 (upval), a1 (val), singleFetchKeymapper (upval), a2 (val), Promise (upval), Result (upval)
        return (u25.Batch(
            {a1},
            singleFetchKeymapper,
            function(a1_2, a2_2) -- Line: 88; upvalues: a2 (upval), Promise (upval), a1 (upval), Result (upval)
                assert(#a2_2 == 1)

                local v1 = a2(a1_2)
                assert((Promise.is(v1)))

                return v1:andThen(
                    function(...) -- Line: 94; upvalues: Promise (upval), a1 (upval), Result (upval)
                        local v1 = {...}
                        assert(#v1 <= 1)

                        local resolve = Promise.resolve
                        local v2 = {}
                        v2[a1] = (Result.new(true, (...)))

                        return resolve(v2)
                    end,
                    function(...) -- Line: 97; upvalues: Promise (upval), a1 (upval), Result (upval)
                        local v1 = {...}
                        assert(#v1 <= 1)

                        local resolve = Promise.resolve
                        local v2 = {}
                        v2[a1] = (Result.new(false, (...)))

                        return resolve(v2)
                    end
                )
            end
        )(a1_2)):andThen(function(a1_2) -- Line: 101; upvalues: a1 (upval), Promise (upval)
            local v1, v2 = a1_2[a1]:unwrap()

            if v1 then
                return Promise.resolve(v2)
            end

            return Promise.reject(v2)
        end)
    end
end

function u25.Batch(a1, a2, a3)
    -- Line: 154
    -- upvalues: u26 (ref), Promise (val), RetrievalStatus (val), BatchUpdateFetchingStatus (val)
    -- upvalues: PromiseUtilities (val), Result (val)
    assert(typeof(a1) == "table")
    assert(typeof(a2) == "function")
    assert(typeof(a3) == "function")

    return function(a1_2)
        -- Line: 159
        -- upvalues: a1 (val), a2 (val), u26 (upval), Promise (upval), RetrievalStatus (upval)
        -- upvalues: BatchUpdateFetchingStatus (upval), a3 (val), PromiseUtilities (upval), Result (upval)
        local v1, v2, v3
        local v4 = {}
        local u2 = {}
        local u3 = {}

        for i, v in ipairs(a1) do
            v3 = a2(v)
            v1 = u26[v3]

            if not v1 then
                table.insert(v4, v)

                u2[v] = v3
            else
                u3[v3] = v1
            end
        end

        local u16 = nil
        local v5 = Promise.new(function(a1) -- Line: 178; upvalues: u16 (ref)
            u16 = a1
        end)

        if not (#v4 > 0) then
            v2 = Promise.resolve({})
        else
            local v6 = {}

            for k, i2 in pairs(u2) do
                table.insert(
                    v6,
                    {key = i2, status = RetrievalStatus.Fetching}
                )

                u26[i2] = v5
            end

            if #v6 > 0 then
                a1_2:dispatch((BatchUpdateFetchingStatus(v6)))
            end

            v2 = a3(a1_2, v4)
            assert((Promise.is(v2)))
        end

        ;((v2:andThen(
            function(a1) -- Line: 209; upvalues: PromiseUtilities (upval), u3 (val)
                local u4 = a1 or {}
                return ((PromiseUtilities.Batch(u3)):andThen(function(a1) -- Line: 212; upvalues: u4 (ref)
                    local v1
                    local v2 = {}

                    for k, v in pairs(a1) do
                        _, v1 = v:unwrap()
                        v2[k] = v1[k]
                    end

                    return u4, v2
                end))
            end,
            function() -- Line: 222
                assert(false, "PerformFetch fetchFunctor should never reject")
            end
        )):andThen(function(a1, a2)
            -- Line: 225
            -- upvalues: u2 (val), Result (upval), RetrievalStatus (upval), u26 (upval), a1_2 (val)
            -- upvalues: BatchUpdateFetchingStatus (upval)
            local Done, v1
            local v2 = {}
            local v3, v4 = a2, a1

            for k, v in pairs(u2) do
                v1 = v4[v]

                if not Result.is(v1) then
                    v3[v] = (Result.error())
                else
                    v3[v] = v1
                end

                Done = v3[v]:unwrap() and RetrievalStatus.Done or RetrievalStatus.Failed
                table.insert(
                    v2,
                    {key = v, status = Done}
                )

                u26[v] = nil
            end

            if #v2 > 0 then
                a1_2:dispatch((BatchUpdateFetchingStatus(v2)))
            end

            return v3
        end)):andThen(function(a1) -- Line: 255; upvalues: u16 (ref)
            u16(a1)
        end)

        return v5
    end
end

return u25