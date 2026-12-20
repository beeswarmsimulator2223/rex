-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.StartMomentsCreationFlow
-- Decompile time: 3.04 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local MomentsCreationFlowOpened = require(Parent.Actions.MomentsCreationFlowOpened)

require(Parent.Types)

local FFlagCapturesInExpUseMomentsCreation = require(Parent.Flags.FFlagCapturesInExpUseMomentsCreation)
local FFlagCapturesCarouselMomentsButton = require(Parent.Flags.FFlagCapturesCarouselMomentsButton)

if FFlagCapturesInExpUseMomentsCreation then
    return function(a1, a2, a3)
        -- Line: 10
        -- upvalues: Parent (val), Parent_2 (val), FFlagCapturesCarouselMomentsButton (val)
        -- upvalues: MomentsCreationFlowOpened (val)
        -- types: a2: string, a3: string?
        return function(a1_2)
            -- Line: 11
            -- upvalues: Parent (upval), Parent_2 (upval), a1 (val), FFlagCapturesCarouselMomentsButton (upval)
            -- upvalues: a3 (val), MomentsCreationFlowOpened (upval), a2 (val)
            local Constants_2 = require(Parent.Constants)

            if (a1_2:getState())[Constants_2.RoduxKey].MomentsCreationFlow.IsOpen then
                return
            end

            local MomentsCreation = require(Parent_2.MomentsCreation)
            local CreationFlowState = MomentsCreation.Enums.CreationFlowState
            local v1 = MomentsCreation.Stores.GetCreationFlowStore(false)

            MomentsCreation.resetCreationFlow(CreationFlowState.Preview)
            v1.onSelectedCaptureUpdated(a1)
            MomentsCreation.beginCreationFlow(if not FFlagCapturesCarouselMomentsButton then "Captures" else if not a3 then "Captures" else a3)
            a1_2:dispatch((MomentsCreationFlowOpened(a1, a2)))
        end
    end
end

local MomentsCreationFlow = require(Parent_2.MomentsCreationFlow)
local CreationFlowState = MomentsCreationFlow.Enums.CreationFlowState
local SelectedCaptureUpdated = MomentsCreationFlow.Actions.SelectedCaptureUpdated
local CreationFlowStateUpdated = MomentsCreationFlow.Actions.CreationFlowStateUpdated

return function(a1, a2, a3)
    -- Line: 37
    -- upvalues: MomentsCreationFlowOpened (val), CreationFlowStateUpdated (val), CreationFlowState (val)
    -- upvalues: SelectedCaptureUpdated (val)
    -- types: a2: string, a3: string?
    return function(a1_2)
        -- Line: 38
        -- upvalues: MomentsCreationFlowOpened (upval), a1 (val), a2 (val), CreationFlowStateUpdated (upval)
        -- upvalues: CreationFlowState (upval), SelectedCaptureUpdated (upval)
        a1_2:dispatch((MomentsCreationFlowOpened(a1, a2)))
        a1_2:dispatch((CreationFlowStateUpdated(CreationFlowState.Preview)))
        a1_2:dispatch((SelectedCaptureUpdated(a1)))
    end
end