-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Hooks.useFocusNavigationRefs
-- Decompile time: 4.38 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useDefaultFocusBehavior = require(Parent.ReactFocusNavigation).useDefaultFocusBehavior
local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = require(Parent_2.Flags.FFlagPurchasePromptVLOPUpsellSettingsEntryPoint)
local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(Parent_2.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)

local function mergeRefs(a1, a2) -- Line: 17
    return function(a1_2) -- Line: 18; upvalues: a1 (val), a2 (val)
        if type(a1) == "function" then
            a1(a1_2)
        elseif a1 ~= nil then
            a1.current = a1_2
        end

        if type(a2) == "function" then
            a2(a1_2)
            return
        end

        if a2 ~= nil then
            a2.current = a1_2
        end
    end
end

return function(a1, a2, a3)
    -- Line: 36
    -- upvalues: useDefaultFocusBehavior (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: FFlagPurchasePromptVLOPUpsellSettingsEntryPoint (val)
    -- upvalues: FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint (val), React (val)
    -- types: a3: boolean?
    local u4, u5 = useDefaultFocusBehavior()
    local v1 = {
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
    }
    local v2 = {}
    v2[FocusNavigationEventNameEnum.NavigateBack] = {handler = InputHandlers.onRelease(a1)}
    v1.customEventHandlers = v2
    v1.isFocusable = if FFlagPurchasePromptVLOPUpsellSettingsEntryPoint then
        a3
    else
        if not FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint then nil else a3
    local u28 = useFocusRoot(v1)
    local v3 = {u28, u5}
    v1 = React.useMemo(
        function() -- Line: 53; upvalues: u28 (val), u5 (val)
            local u0 = u28
            local u1 = u5

            return function(a1) -- Line: 18; upvalues: u0 (val), u1 (val)
                if type(u0) == "function" then
                    u0(a1)
                elseif u0 ~= nil then
                    u0.current = a1
                end

                if type(u1) == "function" then
                    u1(a1)
                    return
                end

                if u1 ~= nil then
                    u1.current = a1
                end
            end
        end,
        v3
    )
    local u41 = React.useRef(nil)
    local v4 = {u4}
    v3 = React.useMemo(
        function() -- Line: 59; upvalues: u41 (val), u4 (val)
            local u0 = u41
            local u1 = u4

            return function(a1) -- Line: 18; upvalues: u0 (val), u1 (val)
                if type(u0) == "function" then
                    u0(a1)
                elseif u0 ~= nil then
                    u0.current = a1
                end

                if type(u1) == "function" then
                    u1(a1)
                    return
                end

                if u1 ~= nil then
                    u1.current = a1
                end
            end
        end,
        v4
    )
    local u53 = React.useRef(false)
    local useEffect = React.useEffect
    local v5 = {u41.current, a2}

    useEffect(
        function() -- Line: 65; upvalues: u41 (val), u53 (val), a2 (val)
            local current = u41.current

            if current and not u53.current then
                u53.current = true

                if a2 then
                    a2(current)
                end
            end
        end,
        v5
    )

    return v1, v3
end