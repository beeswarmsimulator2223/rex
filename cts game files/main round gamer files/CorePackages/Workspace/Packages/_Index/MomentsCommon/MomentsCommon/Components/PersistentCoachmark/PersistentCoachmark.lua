-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.PersistentCoachmark.PersistentCoachmark
-- Decompile time: 1.09 ms

local Parent_2 = script.Parent
local Parent_3 = Parent_2.Parent.Parent
local Parent = Parent_3.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(Parent_3.Utils.createCoachmarkImpressionCache)

local usePersistentCoachmarkViewModel = require(Parent_2.usePersistentCoachmarkViewModel)
local EducationalTooltip = Foundation.EducationalTooltip

return function(a1)
    -- Line: 42
    -- upvalues: usePersistentCoachmarkViewModel (val), React (val), EducationalTooltip (val), Foundation (val)
    -- types: a1: table
    local v1 = usePersistentCoachmarkViewModel({
        impressionCache = a1.impressionCache,
        maxImpressions = a1.maxImpressions,
        autoDismissSeconds = a1.autoDismissSeconds,
        isSessionHandled = a1.isSessionHandled,
        onSessionHandled = a1.onSessionHandled,
        onImpression = a1.onImpression,
        onDismissed = a1.onDismissed,
    })
    local createElement = React.createElement
    local v2 = {LayoutOrder = a1.layoutOrder}
    local isOpen = v1.isOpen and not a1.hidden
    v2.isOpen = isOpen
    v2.onClose = v1.onClose
    local side = a1.side or Foundation.Enums.PopoverSide.Bottom
    v2.side = side
    local align = a1.align or Foundation.Enums.PopoverAlign.End
    v2.align = align
    v2.title = a1.title
    v2.text = a1.text

    return createElement(EducationalTooltip, v2, a1.children)
end