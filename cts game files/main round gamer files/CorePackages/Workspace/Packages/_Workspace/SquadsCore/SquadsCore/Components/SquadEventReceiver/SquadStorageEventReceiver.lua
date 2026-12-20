-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Components.SquadEventReceiver.SquadStorageEventReceiver
-- Decompile time: 4.11 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local AppStorageService = game:GetService("AppStorageService")
local RoduxSquads = require(SquadsCore.RoduxSquads)
local Constants = require(SquadsCore.Common.Constants)
local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local fetchActiveSquad = require(SquadsCore.Thunks.fetchActiveSquad)
local useCurrentSquadId = require(SquadsCore.Hooks.useCurrentSquadId)
local validateSquadId = require(SquadsCore.Common.validateSquadId)
local React = require(Parent.React)
local useDispatch = (require(Parent.RoactUtils)).Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect

return function()
    -- Line: 18
    -- upvalues: useDispatch (val), useCurrentSquadId (val), React (val), SquadExternalContractContext (val)
    -- upvalues: AppStorageService (val), Constants (val), useEffect (val), validateSquadId (val)
    -- upvalues: fetchActiveSquad (val), RoduxSquads (val)
    local u1 = useDispatch()
    local u4 = useCurrentSquadId() or ""
    local u8, u9 = React.useState(false)
    local u15 = React.useContext(SquadExternalContractContext).useIsChatEnabled()
    local v1 = {u4, u8}

    React.useEffect(
        function() -- Line: 27; upvalues: u8 (val), AppStorageService (upval), Constants (upval), u4 (val)
            if u8 then
                AppStorageService:SetItem(Constants.ACTIVE_SQUAD_APP_STORAGE_KEY, u4)
                AppStorageService:Flush()
            end
        end,
        v1
    )

    v1 = {u15}
    useEffect(
        function()
            -- Line: 35
            -- upvalues: u15 (val), AppStorageService (upval), Constants (upval), validateSquadId (upval), u4 (val)
            -- upvalues: u1 (val), fetchActiveSquad (upval), RoduxSquads (upval), u9 (val)
            if not u15 then
                return
            end

            local Item = AppStorageService:GetItem(Constants.ACTIVE_SQUAD_APP_STORAGE_KEY)
            local v1 = validateSquadId(Item)

            if not v1 then
                if Item == "" then
                    if u4 ~= "" and u4 ~= Item then
                        u1(RoduxSquads.Actions.CurrentSquadUpdated(nil))
                        AppStorageService:SetItem(Constants.ACTIVE_SQUAD_APP_STORAGE_KEY, "")
                        AppStorageService:Flush()
                    end
                elseif not v1 or u4 ~= "" and u4 ~= Item then
                    u1(RoduxSquads.Actions.CurrentSquadUpdated(nil))
                    AppStorageService:SetItem(Constants.ACTIVE_SQUAD_APP_STORAGE_KEY, "")
                    AppStorageService:Flush()
                end
            elseif u4 == "" then
                u1(fetchActiveSquad())
            elseif Item == "" then
                if u4 ~= "" and u4 ~= Item then
                    u1(RoduxSquads.Actions.CurrentSquadUpdated(nil))
                    AppStorageService:SetItem(Constants.ACTIVE_SQUAD_APP_STORAGE_KEY, "")
                    AppStorageService:Flush()
                end
            elseif not v1 or u4 ~= "" and u4 ~= Item then
                u1(RoduxSquads.Actions.CurrentSquadUpdated(nil))
                AppStorageService:SetItem(Constants.ACTIVE_SQUAD_APP_STORAGE_KEY, "")
                AppStorageService:Flush()
            end

            u9(true)
        end,
        v1
    )

    return nil
end