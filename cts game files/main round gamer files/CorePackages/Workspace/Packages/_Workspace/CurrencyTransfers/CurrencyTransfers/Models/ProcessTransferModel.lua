-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Models.ProcessTransferModel
-- Decompile time: 1.28 ms

local Parent = (script:FindFirstAncestor("CurrencyTransfers")).Parent
local t = require(Parent.t)
local u9 = {}

function u9.new(a1) -- Line: 11; upvalues: u9 (val)
    assert((u9.isValid(a1)))

    u9.__index = u9
    setmetatable(a1, u9)

    return a1
end

function u9.mock(a1) -- Line: 23; upvalues: u9 (val)
    return (u9.new({success = (a1 or {}).success or true}))
end

function u9.format(a1) -- Line: 33; upvalues: u9 (val)
    return (u9.new({success = a1.success}))
end

u9.isValid = t.strictInterface({success = t.boolean})

return u9