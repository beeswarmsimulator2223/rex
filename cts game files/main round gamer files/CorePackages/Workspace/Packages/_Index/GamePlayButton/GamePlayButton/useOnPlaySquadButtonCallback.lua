-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.useOnPlaySquadButtonCallback
-- Decompile time: 1.19 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local OpenCentralOverlayForGameDetailsSquad = require(GamePlayButton.OpenCentralOverlayForGameDetailsSquad)
local PlayButtonStates = require(GamePlayButton.PlayButtonStates)
local Parent = GamePlayButton.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local GetFFlagIsSquadEnabled = (require(Parent.SharedFlags)).GetFFlagIsSquadEnabled

return function(a1, a2, a3, a4)
    -- Line: 12
    -- upvalues: useDispatch (val), React (val), GetFFlagIsSquadEnabled (val), PlayButtonStates (val)
    -- upvalues: OpenCentralOverlayForGameDetailsSquad (val)
    local u5 = useDispatch()
    return React.useCallback(
        function(a1_2)
            -- Line: 15
            -- upvalues: GetFFlagIsSquadEnabled (upval), a2 (val), PlayButtonStates (upval), u5 (val)
            -- upvalues: OpenCentralOverlayForGameDetailsSquad (upval), a1 (val), a3 (val), a4 (val)
            -- types: a1_2: userdata
            if GetFFlagIsSquadEnabled() and a2 == PlayButtonStates.PlayableWithParty then
                u5(OpenCentralOverlayForGameDetailsSquad(a1, a1_2.AbsolutePosition, a1_2.AbsoluteSize, a3, a4))
            end
        end,
        {u5, a1, a3, a2, a4}
    )
end