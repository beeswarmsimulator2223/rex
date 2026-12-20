-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.testHelpers
-- Decompile time: 0.96 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local HttpService = game:GetService("HttpService")
local DataStatus = (require(DataHydration.DataHydrationTypes)).DataStatus

return {
    jsonOk = function(a1) -- Line: 11; upvalues: HttpService (val)
        return {statusCode = 200, responseBody = HttpService:JSONEncode(a1)}
    end,
    awaitReady = function(a1, a2) -- Line: 15; upvalues: DataStatus (val); types: a2: number?
        local v1 = os.clock() + (a2 or 3)

        while true do
            if (a1.status(false)) ~= DataStatus.NotReady or v1 < os.clock() then
                break
            end

            task.wait()
        end
    end,
}