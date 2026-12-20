-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.TestUtils.expectInvalidRequest
-- Decompile time: 0.81 ms

local Gifting = script:FindFirstAncestor("Gifting")
local FailureReason = require(Gifting.Enums.FailureReason)

return function(a1, a2) -- Line: 7; upvalues: FailureReason (val)
    local success, err = pcall(function() -- Line: 8; upvalues: a2 (val)
        a2:expect()
    end)
    a1(success).toBe(false)

    local v1 = ("expected a formatted gift error, got %*"):format((typeof(err)))
    assert(type(err) == "table", v1)
    a1(err.failureReason).toBe(FailureReason.InvalidInput)
    a1((type(err.errorMessage))).toBe("string")
end