-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiPlayButtonContextualMessage
-- Decompile time: 3.10 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local GamePlayButton = require(Parent.GamePlayButton)
local RoactServiceTags = require(Parent.RoactServiceTags)
local SduiFeedContext = require(Parent.SduiSharedUtilities).SduiFeedContext
local useTokens = Foundation.Hooks.useTokens
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local usePlayButtonContextualMessage = GamePlayButton.usePlayButtonContextualMessage
local usePlayButtonState = GamePlayButton.usePlayButtonState

require(Parent.SduiCoreSystem)

local Text = Foundation.Text
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 30
    -- upvalues: useRoactService (val), RoactServiceTags (val), useTokens (val), React (val), SduiFeedContext (val)
    -- upvalues: usePlayButtonState (val), usePlayButtonContextualMessage (val), View (val), Text (val)
    -- upvalues: GamePlayButton (val)
    -- types: a1: table
    local v1 = useRoactService(RoactServiceTags.RoactNetworking)
    local v2 = useTokens()
    local v3 = React.useContext(SduiFeedContext)
    local v4 = React.useRef(nil)
    local v5 = usePlayButtonState(v1, a1.universeId, a1.fetchDelayInSeconds)
    local v6 = usePlayButtonContextualMessage(a1.universeId, v5.playButtonState, v5.playabilityStatus)

    if v6 ~= nil and v6 ~= "" then
        local createElement = React.createElement
        local v7 = {tag = "size-full-0 auto-xy", LayoutOrder = a1.layoutOrder}
        local v8 = {
            Text = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-medium text-wrap text-align-x-left",
                    textStyle = v2.Color.Content.Emphasis,
                    Text = v6,
                    ref = v4,
                }
            ),
        }
        local createElement_3 = React.createElement
        local PlayButtonContextualMessageImpressionsDetector = GamePlayButton.PlayButtonContextualMessageImpressionsDetector
        local v9 = {
            containerRef = v4,
            universeId = a1.universeId,
            playabilityStatus = v5.playabilityStatus,
            contextualMessage = v6,
        }
        v9.pageContext = a1.sduiContext and a1.sduiContext.appPage or ""
        v9.scrollViewPositionChangedSignal = v3 and v3.scrollViewPositionChangedSignal
        v8.ImpressionsDetector = createElement_3(PlayButtonContextualMessageImpressionsDetector, v9)

        return createElement(View, v7, v8)
    end

    return nil
end)