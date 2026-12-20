-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useChatAttachmentMenuViewModel
-- Decompile time: 6.99 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)

require(Parent.Foundation)

local React = require(Parent.React)
require(BuildExperience.Chat.chatTypes)

local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
require(script.Parent.createComposerAttachmentTelemetry)

local releaseFocusedTextBox = require(BuildExperience.utils.releaseFocusedTextBox)
local useClosableFocusRoot = require(BuildExperience.utils.useClosableFocusRoot)

require(script.Parent.ChatAttachmentMenuView)

return function(a1)
    -- Line: 24
    -- upvalues: React (val), releaseFocusedTextBox (val), FFlagBuildChatAttachmentTelemetry (val)
    -- upvalues: useClosableFocusRoot (val), FocusNavigationUtils (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local useEffect = React.useEffect
    local v2 = {a1.isDisabled}

    useEffect(
        function() -- Line: 28; upvalues: a1 (val), u5 (val)
            if a1.isDisabled then
                u5(false)
            end
        end,
        v2
    )

    local u16 = React.useCallback(
        function() -- Line: 34; upvalues: u5 (val)
            u5(false)
        end,
        {}
    )
    local u21 = React.useCallback(
        function() -- Line: 38; upvalues: releaseFocusedTextBox (upval), u5 (val)
            releaseFocusedTextBox()

            u5(function(a1) -- Line: 40; types: a1: boolean
                return not a1
            end)
        end,
        {}
    )
    local u27 = if not FFlagBuildChatAttachmentTelemetry then nil else React.useRef(false)
    local telemetry = if not FFlagBuildChatAttachmentTelemetry then nil else a1.telemetry
    local useMemo = React.useMemo
    local v3 = if not FFlagBuildChatAttachmentTelemetry then {a1.items} else {a1.items, telemetry}
    local u50 = useMemo(
        function()
            -- Line: 51
            -- upvalues: a1 (val), FFlagBuildChatAttachmentTelemetry (upval), telemetry (val), u27 (val), u5 (val)
            local v1 = {}

            for i, j in a1.items do
                local u20 = assert(j.onActivated, (("Attachment menu item \"%*\" needs an onActivated"):format(j.id)))
                table.insert(
                    v1,
                    {
                        id = j.id,
                        text = j.text,
                        icon = j.icon,
                        onActivated = function()
                            -- Line: 59
                            -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), telemetry (upval), j (val)
                            -- upvalues: u27 (upval), u5 (upval), u20 (val)
                            if FFlagBuildChatAttachmentTelemetry and telemetry ~= nil then
                                telemetry.logMenuItemClick(j.id)

                                u27.current = true
                            end

                            u5(false)
                            u20()
                        end,
                    }
                )
            end

            return v1
        end,
        v3
    )
    local u57 = v1

    if u57 then
        u57 = not a1.isDisabled
    end

    if FFlagBuildChatAttachmentTelemetry then
        local u62 = React.useRef(false)
        local useEffect_2 = React.useEffect
        local v4 = {u57, telemetry, a1.isDisabled}

        useEffect_2(
            function() -- Line: 75; upvalues: u57 (val), u62 (val), u27 (val), telemetry (val), a1 (val)
                if u57 == u62.current then
                    return
                end

                u62.current = u57
                local current = u27.current
                u27.current = false

                if telemetry == nil then
                    return
                end

                if u57 then
                    telemetry.logMenuOpen()
                    return
                end

                if not current and not a1.isDisabled then
                    telemetry.logMenuDismissed()
                end
            end,
            v4
        )
    end

    local u88 = useClosableFocusRoot({
        surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isOpen = u57,
        onClose = u16,
    })

    return React.useMemo(
        function() -- Line: 101; upvalues: u50 (val), u57 (val), a1 (val), u21 (val), u16 (val), u88 (val)
            return {
                items = u50,
                isOpen = u57,
                isDisabled = a1.isDisabled,
                onToggle = u21,
                onClose = u16,
                focusRootRef = u88,
                LayoutOrder = a1.LayoutOrder,
                testId = a1.testId,
            }
        end,
        {
            u50,
            u57,
            a1.isDisabled,
            u21,
            u16,
            u88,
            a1.LayoutOrder,
            a1.testId,
        }
    )
end