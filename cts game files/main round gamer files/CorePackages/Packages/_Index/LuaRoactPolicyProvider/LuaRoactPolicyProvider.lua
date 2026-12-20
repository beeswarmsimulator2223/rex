-- Script path: game:GetService("CorePackages").Packages._Index.LuaRoactPolicyProvider.LuaRoactPolicyProvider
-- Decompile time: 1.00 ms

local connect = require(script.connect)
local Provider = require(script.Provider)
local Logger = require(script.Logger)
local getPolicyImplementations = script.getPolicyImplementations
local fromMemStorageService = require(getPolicyImplementations.fromMemStorageService)
local fromPolicyService = require(getPolicyImplementations.fromPolicyService)
local fromStaticSource = require(getPolicyImplementations.fromStaticSource)
local AppPolicyContext = require(script.AppPolicyContext)

return {
    withGetPolicyImplementation = function(a1) -- Line: 12; upvalues: connect (val), Provider (val)
        assert(a1.read, "expected getPolicyImpl to have `read` function")
        assert(a1.onPolicyChanged, "expected getPolicyImpl to have `onPolicyChanged` function")

        return {connect = connect(a1), Provider = Provider()}
    end,
    GetPolicyImplementations = {
        MemStorageService = fromMemStorageService(),
        PolicyService = fromPolicyService(),
        Static = fromStaticSource(),
    },
    Logger = Logger,
    AppPolicyContext = AppPolicyContext,
}