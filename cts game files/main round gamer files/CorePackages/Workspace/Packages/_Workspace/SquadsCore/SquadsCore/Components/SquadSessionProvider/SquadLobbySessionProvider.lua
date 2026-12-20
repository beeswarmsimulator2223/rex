-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadSessionProvider.SquadLobbySessionProvider
-- Decompile time: 4.00 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SessionService = game:GetService("SessionService")
local Logger = require(SquadsCore.Logger)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local SquadLocationEnum = require(SquadsCore.Enums.SquadLocationEnum)
local SquadRootViewType = require(SquadsCore.Enums.SquadRootViewType)
local SquadViewFlags = require(SquadsCore.Components.SquadExternalContractProvider.SquadViewFlags)
local React = require(Parent.React)
local SessionType = (require(Parent.RobloxAppSessionization)).SessionType
local u42 = React.createContext({
    updateMetadata = function() -- Line: 29
    end,
})

return {
    Context = u42,
    Provider = function(a1)
        -- Line: 32
        -- upvalues: React (val), SquadExternalContractContext (val), SquadLocationEnum (val), SessionType (val)
        -- upvalues: SquadViewFlags (val), SquadRootViewType (val), SessionService (val), Logger (val), u42 (val)
        -- types: a1: table
        local v1 = React.useContext(SquadExternalContractContext)
        local v2 = v1.useSquadViewFlags()
        local v3 = v1.useSquadRootView()
        local SquadLobbyPageInExpSessionInfo = if v1.squadLocation
            ~= SquadLocationEnum.InExperience then
            SessionType.StructuralIdentifier.SquadLobbyPageUASessionInfo
        else
            SessionType.StructuralIdentifier.SquadLobbyPageInExpSessionInfo
        local u29 = false

        if bit32.band(v2, SquadViewFlags.SquadLobby) ~= 0 then
            u29 = v3 ~= SquadRootViewType.None
        end

        local useCallback = React.useCallback
        local v4 = {SquadLobbyPageInExpSessionInfo, v1.squadLocation}
        local u40 = useCallback(
            function()
                -- Line: 44
                -- upvalues: SessionType (upval), SessionService (upval), SquadLobbyPageInExpSessionInfo (val)
                local Level1 = SessionType.StructuralIdentifier.Level1

                if Level1
                    and SessionService:SessionExists(Level1)
                    and not SessionService:SessionExists(SquadLobbyPageInExpSessionInfo) then
                    SessionService:SetSession(Level1, SquadLobbyPageInExpSessionInfo, SquadLobbyPageInExpSessionInfo)
                end
            end,
            v4
        )
        local v5 = {SquadLobbyPageInExpSessionInfo}
        local u46 = React.useCallback(
            function() -- Line: 52; upvalues: SessionService (upval), SquadLobbyPageInExpSessionInfo (val)
                if SessionService:SessionExists(SquadLobbyPageInExpSessionInfo) then
                    SessionService:RemoveSession(SquadLobbyPageInExpSessionInfo)
                end
            end,
            v5
        )
        local v6 = {SquadLobbyPageInExpSessionInfo}
        v4 = React.useCallback(
            function(a1, a2)
                -- Line: 58
                -- upvalues: SessionService (upval), SquadLobbyPageInExpSessionInfo (val), Logger (upval)
                if SessionService:SessionExists(SquadLobbyPageInExpSessionInfo) then
                    SessionService:SetMetadata(SquadLobbyPageInExpSessionInfo, a1, a2)
                    return
                end

                Logger:warning("Squad {} session does not exist, cannot update metadata with key {}, value {}", SquadLobbyPageInExpSessionInfo, a1, a2)
            end,
            v6
        )
        local v7 = {u29, u40, u46}

        React.useEffect(
            function() -- Line: 71; upvalues: u29 (val), u40 (val), u46 (val)
                if not u29 then
                    return function() -- Line: 80
                    end
                end

                u40()

                return function() -- Line: 75; upvalues: u46 (upval)
                    u46()
                end
            end,
            v7
        )

        return React.createElement(
            u42.Provider,
            {value = {updateMetadata = v4}},
            a1.children
        )
    end,
}