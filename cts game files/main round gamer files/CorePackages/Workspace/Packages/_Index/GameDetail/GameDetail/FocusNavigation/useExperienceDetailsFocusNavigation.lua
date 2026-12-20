-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.FocusNavigation.useExperienceDetailsFocusNavigation
-- Decompile time: 4.93 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local React = require(Parent.React)
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiFocusTags = SduiSharedUtilities.SduiFocusTags
local useInitialFocusOnTag = SduiSharedUtilities.useInitialFocusOnTag
local useSelectionOrderTracking = SduiSharedUtilities.useSelectionOrderTracking
local usePageButtonBindings = SduiSharedUtilities.usePageButtonBindings
local useOnNavigateBack = SduiSharedUtilities.useOnNavigateBack
local getSduiFocusActivationStore = SduiSharedUtilities.getSduiFocusActivationStore
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FFlagLuaAppMediaGalleryGamepadSupport = require(Parent.SharedFlags).FFlagLuaAppMediaGalleryGamepadSupport
local CollectionService = game:GetService("CollectionService")
local u37 = {}
u37[Enum.KeyCode.ButtonX] = FocusNavigationEventNameEnum.Play
local ButtonY = Enum.KeyCode.ButtonY
u37[ButtonY] = if not FFlagLuaAppMediaGalleryGamepadSupport then
    FocusNavigationEventNameEnum.DisplayStatsAndInfo
else
    nil
u37[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u37[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

local function findTaggedDescendant(a1, a2)
    -- Line: 34
    -- upvalues: CollectionService (val)
    -- types: a1: string, a2: table
    local current = a2.current

    if not current then
        return nil
    end

    for i, j in CollectionService:GetTagged(a1) do
        if j:IsDescendantOf(current) then
            return j
        end
    end

    return nil
end

return function(a1)
    -- Line: 57
    -- upvalues: React (val), useInitialFocusOnTag (val), SduiFocusTags (val), useSelectionOrderTracking (val)
    -- upvalues: ReactFocusNavigation (val), getSduiFocusActivationStore (val), findTaggedDescendant (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), FFlagLuaAppMediaGalleryGamepadSupport (val)
    -- upvalues: usePageButtonBindings (val), u37 (val), useOnNavigateBack (val)
    -- types: a1: function
    local u4 = React.useRef(nil)
    useInitialFocusOnTag(SduiFocusTags.PrimaryAction, u4)
    useSelectionOrderTracking(u4)

    local u15 = ReactFocusNavigation.useFocusGuiObject()
    local u20 = React.useCallback(
        function() -- Line: 64; upvalues: getSduiFocusActivationStore (upval), SduiFocusTags (upval)
            getSduiFocusActivationStore().activate(SduiFocusTags.PrimaryAction)
        end,
        {}
    )
    local v1 = {u15, u4}
    local u27 = React.useCallback(
        function() -- Line: 68; upvalues: findTaggedDescendant (upval), SduiFocusTags (upval), u4 (val), u15 (val)
            local v1 = findTaggedDescendant(SduiFocusTags.StatsSection, u4)

            if v1 then
                u15(v1)
            end
        end,
        v1
    )
    local v2 = {u20, u27}
    local u43 = useOnNavigateBack(
        a1,
        (usePageButtonBindings(
            u4,
            u37,
            (React.useMemo(
                function()
                    -- Line: 75
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u20 (val)
                    -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (upval), u27 (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.Play] = {handler = InputHandlers.onRelease(u20)}
                    local DisplayStatsAndInfo = FocusNavigationEventNameEnum.DisplayStatsAndInfo
                    v1[DisplayStatsAndInfo] = if not FFlagLuaAppMediaGalleryGamepadSupport then
                        {handler = InputHandlers.onRelease(u27)}
                    else
                        nil

                    return v1
                end,
                v2
            ))
        ))
    )

    return (React.useCallback(
        function(a1) -- Line: 89; upvalues: u4 (val), u43 (val); types: a1: userdata?
            u4.current = a1

            if type(u43) == "function" then
                u43(a1)
                return
            end

            if u43 ~= nil then
                u43.current = a1
            end
        end,
        {u43}
    ))
end