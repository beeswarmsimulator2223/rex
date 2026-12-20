-- Script path: game:GetService("CorePackages").Packages._Index.LuaRoactPolicyProvider.LuaRoactPolicyProvider.getPolicyImplementations.fromPolicyService
-- Decompile time: 2.51 ms

local PolicyService = game:GetService("PolicyService")
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Promise = require(Parent_2.Promise)
local Logger = require(Parent.Logger)

return function(a1) -- Line: 10; upvalues: PolicyService (val), Players (val), Promise (val), Logger (val)
    local v1 = a1 or {}
    local PolicyService_3 = v1.PolicyService or PolicyService
    v1.PolicyService = PolicyService_3
    local PlayersService_2 = v1.PlayersService or Players
    v1.PlayersService = PlayersService_2

    assert(v1.PolicyService, "expected dependencies.PolicyService")
    assert(v1.PlayersService, "expected dependencies.PlayersService")

    local PolicyService_2 = v1.PolicyService
    local PlayersService = v1.PlayersService

    return function()
        -- Line: 21
        -- upvalues: Promise (upval), PlayersService (val), PolicyService_2 (val), Logger (upval)
        return {
            read = function() -- Line: 23
                return nil
            end,
            onPolicyChanged = function(a1)
                -- Line: 27
                -- upvalues: Promise (upval), PlayersService (upval), PolicyService_2 (upval), Logger (upval)
                local BindableEvent = Instance.new("BindableEvent")
                local v1 = BindableEvent.Event:Connect(a1)

                ;((Promise.new(function(a1, a2) -- Line: 33; upvalues: PlayersService (upval), PolicyService_2 (upval)
                    local LocalPlayer = PlayersService.LocalPlayer

                    if not LocalPlayer then
                        a2("LocalPlayer not found")
                        return
                    end

                    local success, err = pcall(function()
                        -- Line: 36
                        -- upvalues: PolicyService_2 (upval), LocalPlayer (val)
                        return PolicyService_2:GetPolicyInfoForPlayerAsync(LocalPlayer)
                    end)

                    if not success then
                        a2("GetPolicyInfoForPlayerAsync had an error when calling")
                        return
                    end

                    if err then
                        a1(err)
                        return
                    end

                    a2("GetPolicyInfoForPlayerAsync return nil value")
                end)):andThen(function(a1) -- Line: 52; upvalues: BindableEvent (val)
                    BindableEvent:Fire(a1)
                end)):catch(function(a1) -- Line: 55; upvalues: Logger (upval)
                    Logger:warning("Could not fetch from PolicyService due to error: {}", a1)
                end)

                return v1
            end,
        }
    end
end