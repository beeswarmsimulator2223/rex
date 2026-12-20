-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.System.SduiDiscoveryDependencyUpdater
-- Decompile time: 5.87 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiInstrumentation = SduiCoreSystem.SduiInstrumentation
local getSduiServiceDependenciesStore = SduiCoreSystem.getSduiServiceDependenciesStore
local getSduiTokensStore = SduiCoreSystem.getSduiTokensStore
local getSduiPolicyStore = SduiCoreSystem.getSduiPolicyStore
local useAppPolicy = (require(Parent.UniversalAppPolicy)).useAppPolicy
local useSduiDependencies = require(ServerDrivenUi.System.useSduiDependencies)
local useSduiSocialData = require(ServerDrivenUi.DataStore.useSduiSocialData)
local SduiInGameFriendsData = require(ServerDrivenUi.DataStore.SduiInGameFriendsData)

return React.memo(function()
    -- Line: 21
    -- upvalues: React (val), SduiInstrumentation (val), useSduiDependencies (val)
    -- upvalues: getSduiServiceDependenciesStore (val), useTokens (val), getSduiTokensStore (val), useAppPolicy (val)
    -- upvalues: getSduiPolicyStore (val), useSduiSocialData (val), SduiInGameFriendsData (val)
    local u7 = useSduiDependencies(
        (React.useMemo(
            function() -- Line: 22; upvalues: SduiInstrumentation (upval)
                return SduiInstrumentation.new()
            end,
            {}
        ))
    )
    local v1 = {u7}

    React.useEffect(
        function() -- Line: 29; upvalues: getSduiServiceDependenciesStore (upval), u7 (val)
            getSduiServiceDependenciesStore().setDependencies(u7)
        end,
        v1
    )

    local u15 = useTokens()
    local v2 = {u15}

    React.useEffect(
        function() -- Line: 34; upvalues: getSduiTokensStore (upval), u15 (val)
            getSduiTokensStore().setTokens(u15)
        end,
        v2
    )

    local u24 = useAppPolicy(function(a1) -- Line: 37
        return a1
    end)
    local v3 = {u24}

    React.useEffect(
        function() -- Line: 40; upvalues: getSduiPolicyStore (upval), u24 (val)
            getSduiPolicyStore().setAppPolicy(u24)
        end,
        v3
    )

    local u32 = useSduiSocialData()
    local v4 = {u32}

    React.useEffect(
        function() -- Line: 45; upvalues: SduiInGameFriendsData (upval), u32 (val)
            SduiInGameFriendsData.setInGameFriendsByGameSignal(u32.getInGameFriendsByGame)
        end,
        v4
    )

    return nil
end)