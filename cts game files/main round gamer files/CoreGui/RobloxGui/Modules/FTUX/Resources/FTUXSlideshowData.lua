-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Resources.FTUXSlideshowData
-- Decompile time: 1.51 ms

local Parent = script.Parent.Parent
local ButtonEnum = require(Parent.Enums.ButtonEnum)
local v1 = {}
local QuestVR = (require(Parent.Enums.PlatformEnum)).QuestVR
v1[QuestVR] = {
    {
        title = "CoreScripts.VRFTUX.Heading.Perspective",
        image = "rbxassetid://13251804809",
        text = {
            "CoreScripts.VRFTUX.Description.Perspective.Body1",
            "CoreScripts.VRFTUX.Description.Perspective.Body2",
        },
        button = ButtonEnum.SkipButton,
    },
    {
        title = "CoreScripts.VRFTUX.Heading.Movement",
        image = "rbxassetid://13251750527",
        text = {
            "CoreScripts.VRFTUX.Description.Movement.Body1",
            "CoreScripts.VRFTUX.Description.Movement.Body2",
            "CoreScripts.VRFTUX.Description.Movement.Body3",
        },
        button = ButtonEnum.SkipButton,
    },
    {
        title = "CoreScripts.VRFTUX.Heading.SafetyBubble.Title",
        image = "rbxassetid://13251806846",
        text = {
            "CoreScripts.VRFTUX.Description.SafetyBubble.Body1",
            "CoreScripts.VRFTUX.Description.SafetyBubble.Body2",
        },
        button = ButtonEnum.NextButton,
    },
    {
        title = "CoreScripts.VRFTUX.Heading.OtherSettings.Title",
        image = "",
        text = {
            "CoreScripts.VRFTUX.Description.OtherSettings.Body1",
            "CoreScripts.VRFTUX.Description.OtherSettings.Body2",
        },
        button = ButtonEnum.NextButton,
    },
}

return v1