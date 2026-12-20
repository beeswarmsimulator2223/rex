-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.useNavigateToGameDetails
-- Decompile time: 1.33 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local React = require(Parent.React)
local OpenGameDetails = require(Parent.GameDetail).OpenGameDetails
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useNavigation = require(Parent.Navigation).useNavigation
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = (require(Parent.RoactServiceTags)).RoactNetworking

return function()
    -- Line: 10
    -- upvalues: useDispatch (val), useNavigation (val), useRoactService (val), RoactNetworking (val), React (val)
    -- upvalues: OpenGameDetails (val)
    local u1 = useDispatch()
    local v1 = useNavigation()
    local u6 = useRoactService(RoactNetworking)
    local u10 = React.useRef(v1)
    u10.current = v1

    return React.useCallback(
        function(a1, a2)
            -- Line: 19
            -- upvalues: u1 (val), OpenGameDetails (upval), u10 (val), u6 (val)
            -- types: a1: string, a2: table
            u1(OpenGameDetails(a1, u10.current, a2, u6))
        end,
        {u1, u6}
    )
end