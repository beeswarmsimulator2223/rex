-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Hooks.useMusicInfo
-- Decompile time: 1.31 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local AssetService = game:GetService("AssetService")
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local CreationFlowMusicInfoRetrieved = require(MomentsCreationFlow.Actions.CreationFlowMusicInfoRetrieved)
local useDispatch = MomentsCommon.Hooks.useDispatch
local useSelector = MomentsCommon.Hooks.useSelector
local Constants = require(MomentsCreationFlow.Constants)

return function(a1)
    -- Line: 18
    -- upvalues: useDispatch (val), useSelector (val), Constants (val), React (val), AssetService (val)
    -- upvalues: CreationFlowMusicInfoRetrieved (val)
    -- types: a1: number?
    local u2 = useDispatch()
    local u5 = useSelector(function(a1_2) -- Line: 21; upvalues: Constants (upval), a1 (val)
        return a1_2[Constants.RoduxKey].Music[a1]
    end)
    local v1 = {a1, u5, u2}

    React.useEffect(
        function()
            -- Line: 25
            -- upvalues: u5 (val), a1 (val), AssetService (upval), u2 (val), CreationFlowMusicInfoRetrieved (upval)
            if not u5 and a1 then
                task.spawn(function()
                    -- Line: 27
                    -- upvalues: AssetService (upval), a1 (upval), u2 (upval), CreationFlowMusicInfoRetrieved (upval)
                    local v1 = AssetService:GetAudioMetadataAsync({a1})[1]
                    u2(
                        CreationFlowMusicInfoRetrieved({[a1] = v1})
                    )
                end)
            end
        end,
        v1
    )

    return u5
end