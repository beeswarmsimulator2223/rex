-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewViewModel
-- Decompile time: 17.85 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ModelViewport = require(Parent.ModelViewport)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local FFlagAvatarWorkshopPreviewAnimations = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewAnimations)
local FFlagAvatarWorkshopPreviewCategoryFocus = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local FFlagAvatarWorkshopPreviewPanZoom = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewPanZoom)
local AvatarPreviewConstants = require(script.Parent.AvatarPreviewConstants)

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)

local AvatarPreviewUtils = require(script.Parent.AvatarPreviewUtils)
require(script.Parent.AvatarPreviewView)
require(AvatarWorkshop.Constants.InventoryPagesData)

local applyPreBuildFilters = require(script.Parent.applyPreBuildFilters)
local createAvatarModelPool = require(script.Parent.createAvatarModelPool)
local createPreviewAnimationPlayer = require(script.Parent.createPreviewAnimationPlayer)

require(AvatarWorkshop.Stores.Creators.createUiStateStore)

local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local useAvatarPreviewFocus = require(script.Parent.useAvatarPreviewFocus)
local u84 = {}

local function isSameBuild(a1, a2) -- Line: 75; types: a1: table?, a2: table
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.avatarState.humanoidDescription == a2.avatarState.humanoidDescription then
            v1 = false

            if a1.avatarState.rigType == a2.avatarState.rigType then
                v1 = a1.preBuildFilters == a2.preBuildFilters
            end
        end
    end

    return v1
end

local function getFilteredState(a1) -- Line: 84; upvalues: applyPreBuildFilters (val); types: a1: table
    if not a1.isFiltered then
        local filterWaiters = a1.filterWaiters

        if not filterWaiters then
            local v1 = {}
            a1.filterWaiters = v1
            local success, err = pcall(applyPreBuildFilters, a1.avatarState, a1.preBuildFilters)
            a1.isFiltered = true

            if not success then
                a1.filterError = err
            else
                a1.filteredState = err
            end

            a1.filterWaiters = nil

            for i, j in v1 do
                task.spawn(j)
            end
        else
            table.insert(filterWaiters, (coroutine.running()))
            coroutine.yield()
        end
    end

    if a1.filterError ~= nil then
        error(a1.filterError, 0)
    end

    return a1.filteredState
end

local u87 = {fieldOfViewDeg = AvatarPreviewConstants.FieldOfViewDeg}
local u89 = {
    duration = 0.5,
    easingStyle = Enum.EasingStyle.Quad,
    easingDirection = Enum.EasingDirection.InOut,
}
local u92 = {rotation = ModelViewport.RotationMode.Yaw}
local u95 = {
    rotation = ModelViewport.RotationMode.Yaw,
    zoom = AvatarPreviewConstants.PanZoom.zoom,
    pan = AvatarPreviewConstants.PanZoom.pan,
}

return function(a1)
    -- Line: 132
    -- upvalues: React (val), FFlagAvatarWorkshopPreviewCategoryFocus (val), useAvatarPreviewFocus (val)
    -- upvalues: AvatarPreviewConstants (val), u89 (val), u87 (val), ModelViewport (val)
    -- upvalues: FFlagAvatarWorkshopPreviewPanZoom (val), u95 (val), u92 (val)
    -- upvalues: FFlagAvatarWorkshopPreviewAnimations (val), SignalsReact (val), getUiStateStore (val)
    -- upvalues: createAvatarModelPool (val), createPreviewAnimationPlayer (val), AvatarPreviewUtils (val)
    -- upvalues: getFilteredState (val), u84 (val)
    -- types: a1: table
    local u44, v1, v2
    local v3, u5 = React.useState(nil)
    local v4 = FFlagAvatarWorkshopPreviewCategoryFocus and a1.followsCategory == true
    local v5 = nil
    local u19 = nil

    if FFlagAvatarWorkshopPreviewCategoryFocus then
        local v6
        v6, v1 = React.useState(nil)
        v5 = v6
        u19 = v1
    end

    if not FFlagAvatarWorkshopPreviewCategoryFocus then
        u44 = nil
    else
        v2 = if not v4 then nil else v3
        u44 = useAvatarPreviewFocus(a1.pageData, v5 or a1.avatarState, v2)
    end

    if not FFlagAvatarWorkshopPreviewCategoryFocus then
        v1 = nil
    else
        v2 = {u44}
        v1 = React.useMemo(
            function() -- Line: 149; upvalues: AvatarPreviewConstants (upval), u44 (val), u89 (upval)
                return {
                    fieldOfViewDeg = AvatarPreviewConstants.FieldOfViewDeg,
                    focus = u44,
                    transition = u89,
                }
            end,
            v2
        )
    end

    local useModelViewport = ModelViewport.useModelViewport
    local v7 = {model = v3, framing = if not v4 then u87 else if not v1 then u87 else v1}
    v7.interaction = if not FFlagAvatarWorkshopPreviewPanZoom then
        u92
    else
        if not v4 then u92 else if not a1.allowsPanZoom then u92 else u95
    v2 = useModelViewport(v7)
    local sceneRefs = v2.sceneRefs
    local refit = v2.refit
    local v8, u93 = React.useState(true)
    local u97 = React.useRef(nil)
    local u105 = if not FFlagAvatarWorkshopPreviewCategoryFocus then nil else React.useRef(v4)

    if u105 then
        u105.current = v4
    end

    local u130 = React.useRef(a1.onBuildFailed)
    u130.current = a1.onBuildFailed
    local u135 = FFlagAvatarWorkshopPreviewAnimations

    if u135 then
        u135 = a1.playsPreviewAnimations == true
    end

    local v9 = nil
    local u153 = nil
    local u158 = nil

    if u135 then
        v9 = SignalsReact.useSignalState((SignalsReact.useSignalState(getUiStateStore)).getPreviewAnimationRequest)
        local v10 = React.useRef(v9)
        v10.current = v9
        u153 = v10
        u158 = React.useRef(nil)
    end

    local useEffect = React.useEffect
    local v11 = {
        refit,
        sceneRefs.worldModel,
        if not FFlagAvatarWorkshopPreviewCategoryFocus then nil else u19,
    }

    useEffect(
        function()
            -- Line: 195
            -- upvalues: createAvatarModelPool (upval), u135 (val), createPreviewAnimationPlayer (upval)
            -- upvalues: AvatarPreviewUtils (upval), u93 (val), getFilteredState (upval), sceneRefs (val), refit (val)
            -- upvalues: u5 (val), u153 (ref), u105 (val), u19 (ref), FFlagAvatarWorkshopPreviewAnimations (upval)
            -- upvalues: u130 (val), u158 (ref), u97 (val)
            local u1 = createAvatarModelPool()
            local u5_2 = if not u135 then nil else createPreviewAnimationPlayer()
            local u6 = nil
            local u7 = false
            local u8 = nil
            local u9 = false
            local u10 = nil
            local u11 = nil
            local u12 = nil
            local u13 = nil
            local u14 = nil

            local function showSpinnerIfNeeded(a1, a2) -- Line: 213; upvalues: AvatarPreviewUtils (upval), u93 (upval)
                local v1 = true

                if a1 ~= nil then
                    v1 = true

                    if a1.rigType == a2.rigType then
                        v1 = AvatarPreviewUtils.needsClusterComposition(a2, a1.humanoidDescription)
                    end
                end

                if v1 then
                    u93(true)
                end
            end

            local function showSpinner() -- Line: 224; upvalues: u93 (upval)
                u93(true)
            end

            local function runBuilds()
                -- Line: 228
                -- upvalues: u7 (ref), u6 (ref), u9 (ref), u14 (ref), getFilteredState (upval), u8 (ref)
                -- upvalues: AvatarPreviewUtils (upval), u93 (upval), sceneRefs (upval), u1 (val), showSpinner (val)
                -- upvalues: u10 (ref), refit (upval), u5 (upval), u5_2 (val), u153 (upval), u11 (ref), u105 (upval)
                -- upvalues: u19 (upval), u12 (ref), u13 (ref), FFlagAvatarWorkshopPreviewAnimations (upval)
                -- upvalues: u130 (upval)
                local err, err_2, err_3, success, success_2, success_3, v1
                u7 = true

                while u6 do
                    if u9 then
                        break
                    end

                    local u3 = u6
                    u6 = nil
                    u14 = nil
                    local u6_2 = nil
                    success, err = pcall(function()
                        -- Line: 238
                        -- upvalues: getFilteredState (upval), u3 (val), u9 (upval), u6_2 (ref), u14 (upval), u8 (upval)
                        -- upvalues: AvatarPreviewUtils (upval), u93 (upval), sceneRefs (upval), u1 (upval)
                        -- upvalues: showSpinner (upval)
                        local v1 = getFilteredState(u3)

                        if u9 then
                            return nil
                        end

                        u6_2 = v1
                        u14 = v1
                        local v2 = u8
                        local v3 = true

                        if v2 ~= nil then
                            v3 = true

                            if v2.rigType == v1.rigType then
                                v3 = AvatarPreviewUtils.needsClusterComposition(v1, v2.humanoidDescription)
                            end
                        end

                        if v3 then
                            u93(true)
                        end

                        local current = sceneRefs.worldModel.current

                        if current then
                            return (u1.build(v1, current, showSpinner))
                        end

                        return nil
                    end)

                    if u9 then
                        break
                    end

                    v1 = if not success then nil else err

                    if not v1 then
                        if not u6 then
                            u13 = u12

                            if FFlagAvatarWorkshopPreviewAnimations
                                and u5_2
                                and u153
                                and u10
                                and u153.current ~= u11 then
                                u11 = u153.current
                                u5_2.play(u10, u11)
                            end
                        end

                        if not success then
                            warn("AvatarPreview failed to build the avatar:", err)

                            local current = u130.current

                            if current then
                                success_3, err_3 = pcall(function() -- Line: 305; upvalues: current (val), u3 (val)
                                    current(u3.avatarState)
                                end)

                                if not success_3 then
                                    warn("AvatarPreview onBuildFailed threw:", err_3)
                                end
                            end
                        end
                    else
                        if v1 ~= u10 then
                            u10 = v1
                            u5(v1)
                        else
                            refit()
                        end

                        if not u5_2 or not u153 then
                            success_2, err_2 = pcall(AvatarPreviewUtils.playIdleAnimation, v1)

                            if not success_2 then
                                warn("AvatarPreview failed to play the idle animation:", err_2)
                            end
                        else
                            u11 = u153.current
                            u5_2.play(v1, u11)
                        end

                        u8 = u6_2

                        if u105 and u19 and u105.current and u6_2 then
                            u19(u6_2)
                        end

                        u12 = u3
                    end

                    if not u6 then
                        u93(false)
                    end
                end

                u14 = nil
                u7 = false
            end

            if FFlagAvatarWorkshopPreviewAnimations and u5_2 and u158 and u153 then
                function u158.current()
                    -- Line: 323
                    -- upvalues: u6 (ref), u7 (ref), u153 (upval), u10 (ref), u11 (ref), u5_2 (val)
                    if not u6 and not u7 then
                        if u10 then
                            u11 = u153.current
                            u5_2.play(u10, u11)
                        end

                        return
                    end

                    if u153.current == nil and u10 then
                        u11 = nil
                        u5_2.play(u10, nil)
                    end
                end
            end

            u97.current = {
                schedule = function(a1)
                    -- Line: 339
                    -- upvalues: u13 (ref), u6 (ref), u7 (ref), getFilteredState (upval), u9 (ref), u14 (ref), u8 (ref)
                    -- upvalues: AvatarPreviewUtils (upval), u93 (upval), runBuilds (val)
                    -- types: a1: table
                    local v1 = u13
                    local v2 = false

                    if v1 ~= nil then
                        v2 = false

                        if v1.avatarState.humanoidDescription
                            == a1.avatarState.humanoidDescription then
                            v2 = false

                            if v1.avatarState.rigType == a1.avatarState.rigType then
                                v2 = v1.preBuildFilters == a1.preBuildFilters
                            end
                        end
                    end

                    if v2 then
                        return
                    end

                    u13 = a1
                    u6 = a1

                    if u7 then
                        task.spawn(function()
                            -- Line: 351
                            -- upvalues: getFilteredState (upval), a1 (val), u9 (upval), u6 (upval), u14 (upval)
                            -- upvalues: u8 (upval), AvatarPreviewUtils (upval), u93 (upval)
                            local success, err = pcall(getFilteredState, a1)

                            if success and not u9 and u6 == a1 then
                                local v1 = u14 or u8
                                local v2 = true

                                if v1 ~= nil then
                                    v2 = true

                                    if v1.rigType == err.rigType then
                                        v2 = AvatarPreviewUtils.needsClusterComposition(err, v1.humanoidDescription)
                                    end
                                end

                                if v2 then
                                    u93(true)
                                end
                            end
                        end)
                        return
                    end

                    task.spawn(runBuilds)
                end,
            }

            return function() -- Line: 364; upvalues: u9 (ref), u97 (upval), u158 (upval), u5_2 (val), u1 (val)
                u9 = true
                u97.current = nil

                if u158 then
                    u158.current = nil
                end

                if u5_2 then
                    u5_2.destroy()
                end

                u1.destroy()
            end
        end,
        v11
    )

    local useEffect_2 = React.useEffect
    v11 = {sceneRefs.viewportFrame}

    useEffect_2(
        function() -- Line: 380; upvalues: sceneRefs (val), AvatarPreviewUtils (upval)
            local current = sceneRefs.viewportFrame.current

            if not current then
                return nil
            end

            local u4 = nil
            local u10 = current.MouseEnter:Connect(function()
                -- Line: 392
                -- upvalues: u4 (ref), AvatarPreviewUtils (upval), current (val)
                if u4 then
                    u4.Interactable = true
                    u4 = nil
                end

                u4 = AvatarPreviewUtils.disableChromeWindowDrag(current)
            end)
            local u15 = current.MouseLeave:Connect(function() -- Line: 386; upvalues: u4 (ref)
                if u4 then
                    u4.Interactable = true
                    u4 = nil
                end
            end)

            return function() -- Line: 397; upvalues: u10 (val), u15 (val), u4 (ref)
                u10:Disconnect()
                u15:Disconnect()

                if u4 then
                    u4.Interactable = true
                    u4 = nil
                end
            end
        end,
        v11
    )

    local preBuildFilters = a1.preBuildFilters

    if not preBuildFilters then
        preBuildFilters = u84
    end

    local useEffect_3 = React.useEffect
    local v12 = {a1.avatarState, preBuildFilters}

    useEffect_3(
        function() -- Line: 406; upvalues: u97 (val), a1 (val), preBuildFilters (val)
            local current = u97.current

            if current then
                current.schedule({avatarState = a1.avatarState, preBuildFilters = preBuildFilters})
            end
        end,
        v12
    )

    if FFlagAvatarWorkshopPreviewAnimations and u135 then
        v12 = {v9}
        React.useEffect(
            function() -- Line: 420; upvalues: u158 (ref)
                local current = if not u158 then nil else u158.current

                if current then
                    current()
                end
            end,
            v12
        )
    end

    return {
        sceneRefs = sceneRefs,
        inputHandlers = v2.inputHandlers,
        isLoading = v8,
        LayoutOrder = a1.LayoutOrder,
    }
end