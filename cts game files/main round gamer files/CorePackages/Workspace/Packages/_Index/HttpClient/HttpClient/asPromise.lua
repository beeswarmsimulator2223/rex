-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.asPromise
-- Decompile time: 2.10 ms

local Parent = script:FindFirstAncestor("HttpClient").Parent
local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)

require(script.Parent.types)

local u17 = {}

return function(a1) -- Line: 16; upvalues: Promise (val), u17 (val), Signals (val)
    local u1 = {}
    return Promise.new(function(a1_2, a2, a3) -- Line: 18; upvalues: u17 (upval), u1 (val), a1 (val), Signals (upval)
        local u3 = false
        local u4 = false

        local function cleanupEffect() -- Line: 22; upvalues: u4 (ref), u17 (upval), u1 (upval), a1 (upval)
            if u4 then
                return
            end

            u4 = true
            local v1 = u17[u1]
            u17[u1] = nil

            if v1 ~= nil then
                v1()
            end

            a1.dispose()
        end

        local function settle(a1_3)
            -- Line: 36
            -- upvalues: u3 (ref), u4 (ref), u17 (upval), u1 (upval), a1 (upval), a1_2 (val), a2 (val)
            if u3 then
                return
            end

            u3 = true

            if not u4 then
                u4 = true
                local v1 = u17[u1]
                u17[u1] = nil

                if v1 ~= nil then
                    v1()
                end

                a1.dispose()
            end

            if a1_3.status == "succeeded" then
                a1_2(a1_3.result)
                return
            end

            a2({
                responseCode = a1_3.errorCode,
                errorMessage = a1_3.error,
                response = a1_3.response,
            })
        end

        local v1 = a1.state(false)

        if v1.status ~= "pending" then
            settle(v1)
            return
        end

        local v2 = Signals.createEffect(function(a1_2) -- Line: 57; upvalues: a1 (upval), settle (val)
            local v1 = a1.state(a1_2)

            if v1.status == "pending" then
                return
            end

            settle(v1)
        end)

        if not u4 then
            u17[u1] = v2
        else
            v2()
        end

        a3(function() -- Line: 70; upvalues: u3 (ref), u4 (ref), u17 (upval), u1 (upval), a1 (upval)
            if u3 then
                return
            end

            u3 = true

            if u4 then
                return
            end

            u4 = true
            local v1 = u17[u1]
            u17[u1] = nil

            if v1 ~= nil then
                v1()
            end

            a1.dispose()
        end)
    end)
end