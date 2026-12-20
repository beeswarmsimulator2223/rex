-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadComponentAccessWrapper
-- Decompile time: 1.39 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local React = (require(Squads.dependencies)).React
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local useAppPolicy = (require(Parent.UniversalAppPolicy)).useAppPolicy

return function(a1)
    -- Line: 16
    -- upvalues: React (val), SquadExternalContractContext (val), useAppPolicy (val)
    -- types: a1: table
    local v1 = React.useContext(SquadExternalContractContext).useParentChannelHasSquadAccess(a1.parentChannelId)

    if useAppPolicy(function(a1) -- Line: 20
            return a1.getCanAccessParty()
        end)
        and v1 then
        return a1.children
    end

    return nil
end