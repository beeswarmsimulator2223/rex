-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatPage.BuildChatPage
-- Decompile time: 1.75 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local BuildChatPageView = require(script.Parent.BuildChatPageView)
local useBuildChatPageViewModel = require(script.Parent.useBuildChatPageViewModel)
local ChatCardEmphasisProvider = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardEmphasisProvider)
local FFlagBuildChatIXPExposure = require(BuildExperience.Flags.FFlagBuildChatIXPExposure)
local FStringBuildChatIXPLayer = require(BuildExperience.Flags.FStringBuildChatIXPLayer)

return function(a1)
    -- Line: 15
    -- upvalues: useBuildChatPageViewModel (val), FFlagBuildChatIXPExposure (val), React (val), IXPServiceWrapper (val)
    -- upvalues: FStringBuildChatIXPLayer (val), ChatCardEmphasisProvider (val), BuildChatPageView (val)
    local v1 = useBuildChatPageViewModel(a1)

    if FFlagBuildChatIXPExposure then
        React.useEffect(
            function() -- Line: 18; upvalues: IXPServiceWrapper (upval), FStringBuildChatIXPLayer (upval)
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringBuildChatIXPLayer)
            end,
            {}
        )
    end

    return React.createElement(ChatCardEmphasisProvider, nil, React.createElement(BuildChatPageView, v1))
end