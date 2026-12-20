-- Script path: game:GetService("CorePackages").Packages._Index.LuaRoactPolicyProvider.LuaRoactPolicyProvider.getPolicyImplementations.fromMemStorageService
-- Decompile time: 7.27 ms

local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local Players = game:GetService("Players")
local u20 = game:DefineFastFlag("FFlagLogFirstGuacRead", false)
local u26 = game:DefineFastFlag("FFlagLogAllGuacRead", false)
local u32 = game:DefineFastFlag("CacheReadParsePolicy", false)
local u38 = game:DefineFastFlag("FixPolicyStalePlayerUpdates", false)
local u44 = game:DefineFastFlag("ClearPolicyOnLogout", false)
local default = nil

if u20 then
    local v1 = game:GetService("CorePackages")
    default = require(v1.Workspace.Packages.LoggingProtocol).default
end

return function(a1)
    -- Line: 21
    -- upvalues: HttpService (val), MemStorageService (val), Players (val), u32 (val), u44 (val), u38 (val), u26 (val)
    -- upvalues: default (ref), u20 (val)
    local v1 = a1 or {}
    local HttpService_3 = v1.HttpService or HttpService
    v1.HttpService = HttpService_3
    local MemStorageService_3 = v1.MemStorageService or MemStorageService
    v1.MemStorageService = MemStorageService_3
    local PlayersService_2 = v1.PlayersService or Players
    v1.PlayersService = PlayersService_2

    assert(v1.HttpService, "expected dependencies.HttpService")
    assert(v1.MemStorageService, "expected dependencies.MemStorageService")
    assert(v1.PlayersService, "expected dependencies.PlayersService")

    local HttpService_2 = v1.HttpService
    local MemStorageService_2 = v1.MemStorageService
    local PlayersService = v1.PlayersService
    local u32_2 = false

    return function(a1)
        -- Line: 36
        -- upvalues: PlayersService (val), HttpService_2 (val), u32 (upval), u44 (upval), MemStorageService_2 (val)
        -- upvalues: u38 (upval), u26 (upval), default (upval), u20 (upval), u32_2 (ref)
        assert(a1, "expected behavior")

        local function getStoreKey() -- Line: 39; upvalues: PlayersService (upval), a1 (val)
            local UserId = -1
            local LocalPlayer = PlayersService.LocalPlayer

            if LocalPlayer and 0 < LocalPlayer.UserId then
                UserId = LocalPlayer.UserId
            end

            return "GUAC:" .. UserId .. ":" .. a1
        end

        local u10 = "GUAC:" .. -1 .. ":" .. a1
        local u11 = nil
        local u12 = nil
        local u13 = nil
        local u14 = nil
        local BindableEvent = Instance.new("BindableEvent")

        local function onPolicyUpdated(a1)
            -- Line: 57
            -- upvalues: u13 (ref), HttpService_2 (upval), u14 (ref), BindableEvent (val)
            if a1 ~= u13 and a1 and #a1 > 0 then
                local success, err = pcall(function() -- Line: 61; upvalues: HttpService_2 (upval), a1 (val)
                    return HttpService_2:JSONDecode(a1)
                end)

                if success then
                    u13 = a1
                    u14 = err

                    BindableEvent:Fire(err)
                end
            end
        end

        if u32 then
            local u20_2 = nil

            local function invalidateForKeyChange()
                -- Line: 77
                -- upvalues: u44 (upval), u11 (ref), u14 (ref), u13 (ref), u12 (ref), PlayersService (upval), a1 (val)
                -- upvalues: u10 (val), MemStorageService_2 (upval), onPolicyUpdated (val)
                local v1 = if not u44 then nil else u11
                u14 = nil
                u13 = nil

                if not u12 then
                    u11 = nil
                    return
                end

                u12:Disconnect()

                u12 = nil
                local UserId = -1
                local LocalPlayer = PlayersService.LocalPlayer

                if LocalPlayer and 0 < LocalPlayer.UserId then
                    UserId = LocalPlayer.UserId
                end

                local v2 = "GUAC:" .. UserId .. ":" .. a1

                if u44 and v1 and v1 ~= v2 and v2 == u10 then
                    MemStorageService_2:RemoveItem(v2)
                end

                u11 = v2
                u12 = MemStorageService_2:BindAndFire(v2, onPolicyUpdated)
            end

            local function localPlayerChanged()
                -- Line: 104
                -- upvalues: u20_2 (ref), PlayersService (upval), u38 (upval), invalidateForKeyChange (val), u14 (ref)
                if u20_2 then
                    u20_2:Disconnect()

                    u20_2 = nil
                end

                if PlayersService.LocalPlayer then
                    u20_2 = (PlayersService.LocalPlayer:GetPropertyChangedSignal("UserId")):Connect(function()
                        -- Line: 110
                        -- upvalues: u38 (upval), invalidateForKeyChange (upval), u14 (upval)
                        if u38 then
                            invalidateForKeyChange()
                            return
                        end

                        u14 = nil
                    end)
                end

                if u38 then
                    invalidateForKeyChange()
                    return
                end

                u14 = nil
            end

            ;(PlayersService:GetPropertyChangedSignal("LocalPlayer")):Connect(localPlayerChanged)
            localPlayerChanged()
        end

        return {
            read = function()
                -- Line: 129
                -- upvalues: u32 (upval), u14 (ref), PlayersService (upval), a1 (val), MemStorageService_2 (upval)
                -- upvalues: HttpService_2 (upval), u26 (upval), default (upval), u20 (upval), u32_2 (upval), u13 (ref)
                if u32 and u14 then
                    return u14
                end

                local UserId = -1
                local LocalPlayer = PlayersService.LocalPlayer

                if LocalPlayer and 0 < LocalPlayer.UserId then
                    UserId = LocalPlayer.UserId
                end

                local v1 = "GUAC:" .. UserId .. ":" .. a1
                local Item = MemStorageService_2:GetItem(v1)

                if Item and #Item > 0 then
                    local success, err = pcall(function() -- Line: 136; upvalues: HttpService_2 (upval), Item (val)
                        return HttpService_2:JSONDecode(Item)
                    end)

                    if success then
                        if u26 then
                            default:logEvent("lua_policy_read_success")
                        elseif u20 and not u32_2 then
                            default:logEvent("lua_policy_read_success")

                            u32_2 = true
                        end

                        u14 = err
                        u13 = Item

                        return err
                    end
                end

                return nil
            end,
            onPolicyChanged = function(a1_2)
                -- Line: 158
                -- upvalues: PlayersService (upval), a1 (val), BindableEvent (val), u12 (ref), u11 (ref), u14 (ref)
                -- upvalues: MemStorageService_2 (upval), onPolicyUpdated (val)
                local UserId = -1
                local LocalPlayer = PlayersService.LocalPlayer

                if LocalPlayer and 0 < LocalPlayer.UserId then
                    UserId = LocalPlayer.UserId
                end

                local v1 = "GUAC:" .. UserId .. ":" .. a1
                local v2 = BindableEvent.Event:Connect(a1_2)

                if u12 and u11 == v1 then
                    if not u14 then
                        return v2
                    end

                    a1_2(u14)

                    return v2
                end

                if u12 then
                    u12:Disconnect()
                end

                u11 = v1
                u12 = MemStorageService_2:BindAndFire(v1, onPolicyUpdated)

                return v2
            end,
        }
    end
end