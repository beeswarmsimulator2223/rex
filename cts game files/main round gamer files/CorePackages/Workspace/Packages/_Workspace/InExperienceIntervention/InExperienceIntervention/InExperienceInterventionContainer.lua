-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.InExperienceInterventionContainer
-- Decompile time: 2.68 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local InExperienceInterventionEventReceiver = require(InExperienceIntervention.InExperienceInterventionEventReceiver)
local InExperienceInterventionUIStateReducer = require(InExperienceIntervention.Reducers.InExperienceInterventionUIStateReducer)
local InExperienceInterventionDialogManager = require(InExperienceIntervention.InExperienceInterventionDialogManager)
local Constants = require(Parent.InterventionShared).Utils.Constants
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization

function InExperienceInterventionContainer()
    -- Line: 12
    -- upvalues: React (val), InExperienceInterventionUIStateReducer (val), Constants (val), useLocalization (val)
    -- upvalues: Cryo (val), InExperienceInterventionEventReceiver (val), InExperienceInterventionDialogManager (val)
    local v1, u6 = React.useReducer(InExperienceInterventionUIStateReducer, Constants.InitialUIState)
    local v2 = useLocalization(Constants.localizationKeys)
    local v3 = {u6}
    local v4 = React.useCallback(
        function(a1) -- Line: 18; upvalues: Cryo (upval), u6 (val)
            u6(
                (Cryo.Dictionary.join(
                    a1,
                    {dispatchTimestamp = DateTime.now().UnixTimestamp}
                ))
            )
        end,
        v3
    )

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            EventReceiver = React.createElement(
                InExperienceInterventionEventReceiver,
                {uiStateDispatch = v4, localizedText = v2}
            ),
            DialogManager = React.createElement(
                InExperienceInterventionDialogManager,
                {uiState = v1, uiStateDispatch = v4}
            ),
        }
    )
end

return InExperienceInterventionContainer