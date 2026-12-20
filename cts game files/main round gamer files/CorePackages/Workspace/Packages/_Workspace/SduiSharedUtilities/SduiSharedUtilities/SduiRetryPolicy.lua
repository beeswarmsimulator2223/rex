-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiRetryPolicy
-- Decompile time: 2.34 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local Cryo = require(Parent.Cryo)

require(Parent.HttpClient)

local u17 = game:DefineFastInt("SduiMaxRetryCount", 2)
local u23 = game:DefineFastInt("SduiRetryJitterMinMs", 100)
local u29 = game:DefineFastInt("SduiRetryJitterMaxMs", 1000)
local u35 = game:DefineFastInt("SduiRetryBudgetSec", 20)
local u41 = game:DefineFastInt("SduiFetchTimeoutHeadroomSec", 10)

local function getDefaultRetryOptions() -- Line: 42; upvalues: u17 (val), u23 (val), u29 (val), u35 (val)
    return {
        maxRetryCount = u17,
        retryJitterMinMs = u23,
        retryJitterMaxMs = u29,
        retryBudgetSec = u35,
        retryOnHttpErrors = {
            [Enum.HttpError.ConnectFail] = true,
            [Enum.HttpError.DnsResolve] = true,
            [Enum.HttpError.NetFail] = true,
        },
    }
end

return {
    resolve = function(a1) -- Line: 57; upvalues: getDefaultRetryOptions (val), Cryo (val), u35 (val); types: a1: table?
        if a1 == nil then
            return (getDefaultRetryOptions())
        end

        if a1.mode == "none" then
            return nil
        end

        local v1 = Cryo.Dictionary.join(getDefaultRetryOptions(), a1.overrides)
        local retryBudgetSec = v1.retryBudgetSec
        v1.retryBudgetSec = if retryBudgetSec == nil then u35 else math.min(retryBudgetSec, u35)

        return v1
    end,
    getRequestDeadlineSec = function() -- Line: 34; upvalues: u35 (val), u41 (val)
        return u35 + u41
    end,
    getFetchTimeoutSec = function() -- Line: 38; upvalues: u35 (val), u41 (val)
        return u35 + u41 + 5
    end,
}