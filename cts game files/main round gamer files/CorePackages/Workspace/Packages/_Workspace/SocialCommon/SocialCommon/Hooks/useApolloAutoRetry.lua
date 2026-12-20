-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Hooks.useApolloAutoRetry
-- Decompile time: 5.38 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local u18 = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({})
local StatusCodesToRetry = require(script.Parent.StatusCodesToRetry)

local function shouldRetryRequest(a1) -- Line: 10; upvalues: u18 (val), StatusCodesToRetry (val)
    if a1.error then
        local v1 = u18.Dictionary.getDeepValue(a1, "error.graphQLErrors")

        if v1 and v1[1] then
            return StatusCodesToRetry[u18.Dictionary.getDeepValue(v1[1], "extensions.status")]
                or false
        end
    end

    return false
end

return function(a1, a2)
    -- Line: 22
    -- upvalues: React (val), u18 (val), StatusCodesToRetry (val), Cryo (val)
    -- types: a2: table
    local u5, u6 = React.useState(0)
    local u10, u11 = React.useState(false)
    local v1 = {a1, u10, u5}

    React.useEffect(
        function()
            -- Line: 26
            -- upvalues: a1 (val), u18 (upval), StatusCodesToRetry (upval), u5 (val), a2 (val), u10 (val), u11 (val)
            -- upvalues: u6 (val)
            local v1
            local v2 = a1

            if not v2.error then
                v1 = false
            else
                local v3 = u18.Dictionary.getDeepValue(v2, "error.graphQLErrors")

                if not v3 or not v3[1] then
                    v1 = false
                else
                    local v4 = u18.Dictionary.getDeepValue(v3[1], "extensions.status")
                    v1 = StatusCodesToRetry[v4] or false
                end
            end

            if v1 and u5 < a2.retryCount and not u10 then
                u11(true)

                task.delay(
                    2 ^ u5 + math.random(),
                    function() -- Line: 30; upvalues: a1 (upval), u11 (upval), u6 (upval), u5 (upval)
                        a1:refetch()
                        u11(false)
                        u6(u5 + 1)
                    end
                )
            end
        end,
        v1
    )

    return (React.useMemo(
        function()
            -- Line: 38
            -- upvalues: Cryo (upval), a1 (val), u18 (upval), StatusCodesToRetry (upval), u5 (val), a2 (val)
            local v1
            local join = Cryo.Dictionary.join
            local v2 = {}

            if not a1.error then
                v1 = false
            else
                local v3 = u18.Dictionary.getDeepValue(a1, "error.graphQLErrors")

                if not v3 or not v3[1] then
                    v1 = false
                else
                    local v4 = u18.Dictionary.getDeepValue(v3[1], "extensions.status")
                    v1 = StatusCodesToRetry[v4] or false
                end
            end

            if v1 then
                v1 = u5 < a2.retryCount
            end

            v2.isRetrying = v1
            v2.retryCount = u5

            return join(a1, v2)
        end,
        {a1, u5}
    ))
end