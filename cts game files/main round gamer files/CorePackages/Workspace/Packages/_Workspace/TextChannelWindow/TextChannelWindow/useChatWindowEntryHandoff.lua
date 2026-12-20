-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useChatWindowEntryHandoff
-- Decompile time: 5.14 ms

local GuiService = game:GetService("GuiService")
local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)
local useSelectionActivateAction = require(script.Parent.FocusNavigation.useSelectionActivateAction)

return function(a1)
    -- Line: 29
    -- upvalues: GuiService (val), React (val), useSelectionActivateAction (val)
    -- types: a1: table
    local guiService = a1.guiService

    if not guiService then
        guiService = GuiService
    end

    local enabled = a1.enabled
    local windowInstance = a1.windowInstance
    local focusTargetRef = a1.focusTargetRef
    local u10 = React.useRef(a1.setSelection)
    u10.current = a1.setSelection
    local v1 = {enabled, windowInstance, focusTargetRef, guiService}

    React.useEffect(
        function() -- Line: 41; upvalues: enabled (val), windowInstance (val), focusTargetRef (val), guiService (val)
            if enabled and windowInstance ~= nil then
                local Selectable = windowInstance.Selectable
                windowInstance.Selectable = true

                return function()
                    -- Line: 47
                    -- upvalues: windowInstance (upval), Selectable (val), focusTargetRef (upval), guiService (upval)
                    windowInstance.Selectable = Selectable

                    if focusTargetRef.current ~= nil
                        and guiService.SelectedCoreObject == focusTargetRef.current then
                        guiService.SelectedCoreObject = nil

                        if windowInstance:IsDescendantOf(game) then
                            guiService.SelectedObject = windowInstance
                        end
                    end
                end
            end
        end,
        v1
    )

    v1 = {guiService, focusTargetRef}
    local v2 = React.useCallback(
        function(a1) -- Line: 58; upvalues: focusTargetRef (val), u10 (val), guiService (val)
            if a1 == Enum.UserInputState.Begin then
                local current = focusTargetRef.current

                if current ~= nil then
                    local current_2 = u10.current

                    if not current_2 then
                        guiService.SelectedCoreObject = current
                    else
                        current_2(current)
                    end
                end

                guiService.SelectedObject = nil
            end

            return Enum.ContextActionResult.Sink
        end,
        v1
    )
    local v3 = {guiService, windowInstance}
    local v4 = React.useCallback(
        function() -- Line: 75; upvalues: guiService (val), windowInstance (val)
            return guiService.SelectedObject == windowInstance
        end,
        v3
    )
    local v5 = {guiService, windowInstance}
    v1 = React.useMemo(
        function() -- Line: 79; upvalues: windowInstance (val), guiService (val)
            if windowInstance ~= nil then
                return (guiService:GetPropertyChangedSignal("SelectedObject"))
            end

            return nil
        end,
        v5
    )

    useSelectionActivateAction({
        actionNamePrefix = "EnterTextChannelWindow",
        enabled = enabled,
        active = windowInstance ~= nil,
        onAction = v2,
        shouldBind = v4,
        rebindSignal = v1,
        contextActionService = a1.contextActionService,
    })
end