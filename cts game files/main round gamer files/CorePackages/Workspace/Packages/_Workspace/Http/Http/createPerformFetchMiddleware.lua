-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.createPerformFetchMiddleware
-- Decompile time: 6.02 ms

local Http = script:FindFirstAncestor("Http")
local UpdateFetchingStatus = require(Http.Actions).UpdateFetchingStatus
local BatchUpdateFetchingStatus = require(Http.Actions).BatchUpdateFetchingStatus

return function(a1) -- Line: 5; upvalues: BatchUpdateFetchingStatus (val), UpdateFetchingStatus (val)
    local u1 = {}
    local u2 = false
    local u3 = a1 or 0

    return function(a1, a2)
        -- Line: 10
        -- upvalues: u2 (ref), u3 (val), u1 (ref), BatchUpdateFetchingStatus (upval), UpdateFetchingStatus (upval)
        local function runBatchDispatcher()
            -- Line: 11
            -- upvalues: u2 (upval), u3 (upval), u1 (upval), a2 (val), BatchUpdateFetchingStatus (upval)
            if u2 then
                return
            end

            u2 = true
            task.delay(
                u3,
                function()
                    -- Line: 17
                    -- upvalues: u1 (upval), u2 (upval), a2 (upval), BatchUpdateFetchingStatus (upval)
                    local v1 = u1
                    u1 = {}
                    u2 = false

                    a2:dispatch((BatchUpdateFetchingStatus(v1, true)))
                end
            )
        end

        return function(a1_2)
            -- Line: 26
            -- upvalues: UpdateFetchingStatus (upval), u1 (upval), u2 (upval), u3 (upval), a2 (val)
            -- upvalues: BatchUpdateFetchingStatus (upval), a1 (val)
            if a1_2.type == UpdateFetchingStatus.name then
                table.insert(u1, a1_2)

                if not u2 then
                    u2 = true
                    task.delay(
                        u3,
                        function()
                            -- Line: 17
                            -- upvalues: u1 (upval), u2 (upval), a2 (upval), BatchUpdateFetchingStatus (upval)
                            local v1 = u1
                            u1 = {}
                            u2 = false

                            a2:dispatch((BatchUpdateFetchingStatus(v1, true)))
                        end
                    )
                end

                return nil
            end

            if a1_2.type == BatchUpdateFetchingStatus.name
                and not a1_2.shouldImmediatelyDispatch then
                for k, v in pairs(a1_2.fetchingStatuses) do
                    table.insert(u1, v)
                end

                if not u2 then
                    u2 = true
                    task.delay(
                        u3,
                        function()
                            -- Line: 17
                            -- upvalues: u1 (upval), u2 (upval), a2 (upval), BatchUpdateFetchingStatus (upval)
                            local v1 = u1
                            u1 = {}
                            u2 = false

                            a2:dispatch((BatchUpdateFetchingStatus(v1, true)))
                        end
                    )
                end

                return nil
            end

            return a1(a1_2)
        end
    end
end