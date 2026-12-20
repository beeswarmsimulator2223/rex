-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.DataHydrationUtils
-- Decompile time: 5.40 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Players = game:GetService("Players")
local Cryo = require(Parent.Cryo)

return {
    areAllKeysPresent = function(a1, a2) -- Line: 67; types: a2: table
        if a1 ~= nil and type(a1) == "table" then
            for i, j in a2 do
                if a1[j] == nil then
                    return false
                end
            end

            return true
        end

        return #a2 == 0
    end,
    getLocalPlayerUserId = function() -- Line: 8; upvalues: Players (val)
        local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil

        if UserId ~= nil and not (UserId <= 0) then
            return UserId
        end

        return nil
    end,
    observeLocalPlayerUserId = function(a1) -- Line: 17; upvalues: Players (val); types: a1: function
        local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil
        local u9 = if UserId == nil then nil else if not (UserId <= 0) then UserId else nil
        local u24 = nil
        local u13 = false

        local function notifyIfChanged() -- Line: 23; upvalues: Players (upval), u9 (ref), a1 (val)
            local v1
            local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil

            if (if UserId == nil then nil else if not (UserId <= 0) then UserId else nil) == u9 then
                return
            end

            u9 = v1
            a1(v1)
        end

        local function bindLocalPlayer() -- Line: 32; upvalues: u24 (ref), Players (upval), notifyIfChanged (val)
            if u24 ~= nil then
                u24:Disconnect()

                u24 = nil
            end

            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer ~= nil then
                u24 = (LocalPlayer:GetPropertyChangedSignal("UserId")):Connect(notifyIfChanged)
            end
        end

        if u24 ~= nil then
            u24:Disconnect()

            u24 = nil
        end

        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer ~= nil then
            u24 = (LocalPlayer:GetPropertyChangedSignal("UserId")):Connect(notifyIfChanged)
        end

        local u53 = (Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
            -- Line: 45
            -- upvalues: u24 (ref), Players (upval), notifyIfChanged (val), u9 (ref), a1 (val)
            local v1

            if u24 ~= nil then
                u24:Disconnect()

                u24 = nil
            end

            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer ~= nil then
                u24 = (LocalPlayer:GetPropertyChangedSignal("UserId")):Connect(notifyIfChanged)
            end

            local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil

            if (if UserId == nil then nil else if not (UserId <= 0) then UserId else nil) == u9 then
                return
            end

            u9 = v1
            a1(v1)
        end)

        return function() -- Line: 50; upvalues: u13 (ref), u24 (ref), u53 (ref)
            if u13 then
                return
            end

            u13 = true

            if u24 ~= nil then
                u24:Disconnect()

                u24 = nil
            end

            if u53 ~= nil then
                u53:Disconnect()

                u53 = nil
            end
        end
    end,
    mergeListsWithoutDuplicates = function(a1, a2, a3) -- Line: 79; upvalues: Cryo (val); types: a1: table?, a2: table?, a3: string?
        if a2 and #a2 ~= 0 then
            if a1 and #a1 ~= 0 then
                local u14 = Cryo.List.toSet(
                    Cryo.List.map(
                        a1,
                        function(a1) -- Line: 87; upvalues: a3 (val)
                            if a3 then
                                return a1[a3]
                            end

                            return a1
                        end
                    )
                )
                return Cryo.List.join(
                    table.clone(a1),
                    (Cryo.List.filter(
                        a2,
                        function(a1) -- Line: 92; upvalues: a3 (val), u14 (val)
                            return not u14[if not a3 then a1 else a1[a3]]
                        end
                    ))
                )
            end

            return a2
        end

        if a1 then
            return a1
        end

        return {}
    end,
}