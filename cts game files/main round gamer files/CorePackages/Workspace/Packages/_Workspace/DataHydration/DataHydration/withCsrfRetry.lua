-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.withCsrfRetry
-- Decompile time: 4.43 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
require(Parent.HttpClient)

local function getCsrfToken(a1) -- Line: 14
    local headers = a1.headers

    if headers == nil then
        return nil
    end

    for i, j in headers do
        if string.lower((tostring(i))) == "x-csrf-token" then
            return j
        end
    end

    return nil
end

local function mergeHeaders(a1, a2) -- Line: 27; types: a1: table?, a2: table
    local v1 = {}

    if a1 then
        for i, j in a1 do
            v1[i] = j
        end
    end

    for k, n in a2 do
        v1[k] = n
    end

    return v1
end

return function(a1) -- Line: 40; upvalues: getCsrfToken (val)
    return {
        request = function(a1_2, a2) -- Line: 41; upvalues: a1 (val), getCsrfToken (upval); types: a2: function
            local u2 = false
            local u3 = nil
            u3 = a1.request(
                a1_2,
                function(a1_3, a2_2)
                    -- Line: 48
                    -- upvalues: u2 (ref), a2 (val), getCsrfToken (upval), a1_2 (val), u3 (ref), a1 (upval)
                    if u2 then
                        return
                    end

                    if a1_3 and typeof(a2_2) == "table" then
                        if a2_2.statusCode ~= 403 then
                            a2(true, a2_2)
                            return
                        end

                        local v1 = getCsrfToken(a2_2)

                        if v1 == nil then
                            a2(true, a2_2)
                            return
                        end

                        local v2 = {url = a1_2.url, method = a1_2.method, body = a1_2.body}
                        local headers = a1_2.headers
                        local v3 = {}

                        if headers then
                            for i, j in headers do
                                v3[i] = j
                            end
                        end

                        for k, n in {["x-csrf-token"] = v1} do
                            v3[k] = n
                        end

                        v2.headers = v3
                        u3 = a1.request(
                            v2,
                            function(a1, a2_2) -- Line: 73; upvalues: u2 (upval), a2 (upval)
                                if u2 then
                                    return
                                end

                                a2(a1, a2_2)
                            end
                        )

                        return
                    end

                    a2(a1_3, a2_2)
                end
            )

            return function() -- Line: 81; upvalues: u2 (ref), u3 (ref)
                if u2 then
                    return
                end

                u2 = true

                if u3 then
                    u3()
                end
            end
        end,
    }
end