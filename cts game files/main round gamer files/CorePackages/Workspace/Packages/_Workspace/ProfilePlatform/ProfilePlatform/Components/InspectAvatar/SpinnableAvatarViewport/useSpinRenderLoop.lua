-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.SpinnableAvatarViewport.useSpinRenderLoop
-- Decompile time: 30.88 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)

require(Parent.EditProfileBackground)

local AvatarSpin = script.Parent.Parent.AvatarSpin
local AvatarSpinPhysics = require(AvatarSpin.AvatarSpinPhysics)
local CalloutLayout = require(AvatarSpin.CalloutLayout)
local CalloutScoring = require(AvatarSpin.CalloutScoring)
local Easing = require(AvatarSpin.Easing)

require(AvatarSpin.ItemAnchors)

local PinSeparation = require(AvatarSpin.PinSeparation)
local ItemVisibility = require(AvatarSpin.ItemVisibility)
local ViewportProjection = require(AvatarSpin.ViewportProjection)
local GetInspectAvatarSpinIntroStore = require(ProfilePlatform.Stores.GetInspectAvatarSpinIntroStore)

require(script.Parent.SpinnableAvatarViewportView)
require(script.Parent.useSpinDragInput)

local u62 = Vector2.new(140, 60)
local u65 = table.freeze({})

return function(a1)
    -- Line: 74
    -- upvalues: React (val), CalloutScoring (val), u62 (val), ViewportProjection (val), CalloutLayout (val)
    -- upvalues: ItemVisibility (val), HttpService (val), u65 (val), PinSeparation (val), Easing (val)
    -- upvalues: AvatarSpinPhysics (val), GetInspectAvatarSpinIntroStore (val)
    -- types: a1: table
    local scene = a1.scene
    local physicsRef = a1.physicsRef
    local baseCFrameRef = a1.baseCFrameRef
    local dragRef = a1.dragRef
    local wasThrownRef = a1.wasThrownRef
    local isClosingRef = a1.isClosingRef
    local focusedIdRef = a1.focusedIdRef
    local itemAnchors = a1.itemAnchors
    local rankingById = a1.rankingById
    local coverageById = a1.coverageById
    local runService = a1.runService
    local snapHapticOverride = a1.snapHapticOverride
    local setShowHint = a1.setShowHint
    local v1, u18 = React.useState({})
    local v2, u23 = React.useState(false)
    local u27, u28 = React.useBinding({})
    local u32 = React.useRef({})
    local u36 = React.useRef({})
    local u40 = React.useRef(false)
    local u44 = React.useRef(false)
    local u48 = React.useRef({})
    local u52 = React.useRef({})
    local u56 = React.useRef(false)
    local u60 = React.useRef(a1.onCalloutsRevealed)
    u60.current = a1.onCalloutsRevealed
    local useEffect = React.useEffect
    local v3 = {a1.focusedId}

    useEffect(
        function() -- Line: 106; upvalues: u56 (val)
            u56.current = true
        end,
        v3
    )

    v3 = {rankingById, coverageById}
    local u74 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 111
            -- upvalues: u48 (val), CalloutScoring (upval), rankingById (val), focusedIdRef (val), u32 (val)
            -- upvalues: coverageById (val), u62 (upval), ViewportProjection (upval), u36 (val), CalloutLayout (upval)
            -- types: a1: table, a3: userdata
            local isEligible, v1, v2, v3, weight, weight_2
            local v4 = {}
            local v5 = {}
            local v6 = {}
            local current = u48.current
            local v7 = nil
            local v8 = nil
            local v9, v10 = a2, a3

            for i, j in a1, v7, v8 do
                if not current[j.itemId] then
                    weight = j.weight

                    if CalloutScoring.PIN_WEIGHT < weight then
                        table.insert(
                            v6,
                            {
                                id = j.itemId,
                                x = j.position.X,
                                y = j.position.Y,
                            }
                        )
                    end

                    v1 = rankingById[j.itemId]
                    v2 = j.itemId == focusedIdRef.current

                    if v1 then
                        isEligible = CalloutScoring.isEligible
                        weight_2 = j.weight

                        if isEligible(weight_2, u32.current[j.itemId] == true, v2) then
                            v3 = {
                                id = j.itemId,
                                x = j.position.X,
                                y = j.position.Y,
                                score = CalloutScoring.score(j.weight, v1.statusKind, coverageById[j.itemId] or 1, v1.priceRank),
                            }
                            table.insert(if not CalloutScoring.isLastResort(v1.statusKind) or v2 then v4 else v5, v3)
                        end
                    end
                end
            end

            local v11 = {
                margin = 8,
                top = 56,
                bottom = 8,
                gap = 6,
                maxCount = 4,
                viewportSize = v9.viewportSize,
                cardSize = u62,
                avatarRect = ViewportProjection.projectBounds(v10, v9),
                pins = v6,
                focusId = focusedIdRef.current,
                previousKeys = u36.current,
            }
            v7 = CalloutLayout.layout(v4, v11)

            if #v7 == 0 and #v5 > 0 then
                v7 = CalloutLayout.layout(v5, v11)
            end

            v8 = {}

            for k, n in v7 do
                v8[n.id] = true
                u36.current[n.id] = n.key
            end

            u32.current = v8

            return v7
        end,
        v3
    )
    local v4 = {
        scene,
        itemAnchors,
        rankingById,
        coverageById,
        u74,
        runService,
        u27,
        u28,
        snapHapticOverride,
        setShowHint,
    }

    React.useEffect(
        function()
            -- Line: 175
            -- upvalues: scene (val), physicsRef (val), baseCFrameRef (val), ItemVisibility (upval)
            -- upvalues: snapHapticOverride (val), u27 (val), HttpService (upval), runService (val), isClosingRef (val)
            -- upvalues: u65 (upval), u28 (val), itemAnchors (val), CalloutScoring (upval), rankingById (val)
            -- upvalues: coverageById (val), focusedIdRef (val), u32 (val), PinSeparation (upval), u48 (val)
            -- upvalues: Easing (upval), u56 (val), u44 (val), u40 (val), u23 (val), u52 (val), CalloutLayout (upval)
            -- upvalues: wasThrownRef (val), AvatarSpinPhysics (upval), dragRef (val)
            -- upvalues: GetInspectAvatarSpinIntroStore (upval), setShowHint (val), u74 (val), u18 (val), u60 (val)
            if scene and physicsRef.current then
                local character = scene.character
                local current = baseCFrameRef.current
                local u12 = ItemVisibility.createRaycastCheck(scene.worldModel, character)
                local u13 = nil
                local u14 = 0
                local u15 = 0
                local u16 = 0.2
                local u17 = false
                local u18_2 = nil
                local u20 = snapHapticOverride

                if not u20 then
                    function u20() -- Line: 191; upvalues: u18_2 (ref), scene (upval)
                        pcall(function() -- Line: 192; upvalues: u18_2 (upval), scene (upval)
                            if not u18_2 then
                                local HapticEffect = Instance.new("HapticEffect")
                                HapticEffect.Type = Enum.HapticEffectType.UIClick
                                HapticEffect.Parent = scene.worldModel
                                u18_2 = HapticEffect
                            end

                            u18_2:Play()
                        end)
                    end
                end

                local u21 = true
                local u22 = nil
                local u26 = u27:getValue()
                local u33 = "InspectAvatarSpin_" .. HttpService:GenerateGUID(false)

                runService:BindToRenderStep(
                    u33,
                    Enum.RenderPriority.Camera.Value + 1,
                    function(a1)
                        -- Line: 208
                        -- upvalues: physicsRef (upval), u13 (ref), character (val), current (val), scene (upval)
                        -- upvalues: u22 (ref), u21 (ref), isClosingRef (upval), u26 (ref), u65 (upval), u28 (upval)
                        -- upvalues: ItemVisibility (upval), itemAnchors (upval), u12 (val), CalloutScoring (upval)
                        -- upvalues: rankingById (upval), coverageById (upval), focusedIdRef (upval), u32 (upval)
                        -- upvalues: PinSeparation (upval), u48 (upval), Easing (upval), u56 (upval), u14 (ref)
                        -- upvalues: u15 (ref), u44 (upval), u40 (upval), u23 (upval), u16 (ref), u52 (upval)
                        -- upvalues: CalloutLayout (upval), wasThrownRef (upval), AvatarSpinPhysics (upval), u20 (val)
                        -- upvalues: u17 (ref), dragRef (upval), GetInspectAvatarSpinIntroStore (upval)
                        -- upvalues: setShowHint (upval), u74 (upval), u18 (upval), u60 (upval)
                        -- types: a1: number
                        local v1, v2, v3, v4, v5
                        local current_2 = physicsRef.current

                        current_2:update(a1)

                        if current_2.angle ~= u13 then
                            u13 = current_2.angle
                            character:PivotTo(current * (CFrame.Angles(0, math.rad(current_2.angle), 0)))
                        end

                        local v6 = {
                            rootCFrame = character:GetPivot(),
                            cameraCFrame = scene.camera.CFrame,
                            fieldOfView = scene.camera.FieldOfView,
                            viewportSize = scene.viewportFrame.AbsoluteSize,
                        }

                        if v6.viewportSize ~= u22 then
                            u22 = v6.viewportSize
                            u21 = true
                        end

                        if isClosingRef.current then
                            if u26 ~= u65 then
                                u26 = u65
                                u28(u65)
                            end

                            return
                        end

                        local v7 = ItemVisibility.evaluate(itemAnchors, v6, u12)
                        local v8 = {}
                        local v9 = nil
                        local v10 = nil
                        local v11 = a1

                        for i, j in v7, v9, v10 do
                            if not (j.weight <= CalloutScoring.PIN_WEIGHT) then
                                v1 = rankingById[j.itemId]
                                v2 = if not v1 then
                                    0
                                else
                                    CalloutScoring.score(j.weight, v1.statusKind, coverageById[j.itemId] or 1, v1.priceRank)
                                v3 = if j.itemId ~= focusedIdRef.current then
                                    if not u32.current[j.itemId] then 0 else 1000000
                                else
                                    2000000

                                table.insert(
                                    v8,
                                    {
                                        id = j.itemId,
                                        position = j.position,
                                        priority = v2 + v3,
                                    }
                                )
                            end
                        end

                        local v12 = PinSeparation.resolve(
                            v8,
                            {minDistance = 20, hysteresis = 4, previouslyHidden = u48.current}
                        )
                        u48.current = v12
                        v10 = {}
                        local v13 = v7
                        local v14 = nil
                        v1 = nil

                        for k, n in v13, v14, v1 do
                            v4 = n.itemId == focusedIdRef.current
                            v5 = if not v12[n.itemId] then
                                Easing.smoothstep(CalloutScoring.PIN_WEIGHT, 0.55, n.weight)
                            else
                                0
                            v10[n.itemId] = {position = n.position, opacity = v5, isFocused = v4}
                        end

                        if not PinSeparation.pinStatesEqual(v10, u26) then
                            u26 = v10
                            u28(v10)
                        end

                        if u56.current then
                            u56.current = false
                            u21 = true
                        end

                        if not current_2:isSettled() then
                            u14 = 0
                            u15 = 0
                            u21 = true
                            u44.current = false

                            if u40.current then
                                u40.current = false
                                u23(false)
                            end

                            return
                        end

                        u14 = u14 + v11
                        u16 = u16 - v11

                        if u40.current and not u21 and u16 <= 0 then
                            local v15, v16
                            u16 = 0.2
                            v13 = {}

                            for m, i5 in v10 do
                                if 0 < i5.opacity then
                                    table.insert(
                                        v13,
                                        {
                                            id = m,
                                            x = i5.position.X,
                                            y = i5.position.Y,
                                        }
                                    )
                                end
                            end

                            v14 = {}
                            v2 = nil
                            v3 = nil

                            for i6, i7 in u52.current, v2, v3 do
                                if i7.id ~= focusedIdRef.current then
                                    v15 = v10[i7.id]
                                    v16 = table.clone(i7)

                                    if v15 then
                                        v16.anchorX = v15.position.X
                                        v16.anchorY = v15.position.Y
                                    end

                                    table.insert(v14, v16)
                                end
                            end

                            if #CalloutLayout.findProblems(v14, v13) > 0 then
                                u21 = true
                                u14 = 0.14
                                u16 = 0.5
                            end
                        end

                        if wasThrownRef.current then
                            wasThrownRef.current = false
                            v13 = AvatarSpinPhysics.normalizeAngle(current_2.angle)

                            if (math.abs(v13 - (math.round(v13 / 90)) * 90))
                                < AvatarSpinPhysics.SNAP_TOLERANCE_DEGREES then
                                u20()
                            end
                        end

                        if not u17
                            and not dragRef.current
                            and not GetInspectAvatarSpinIntroStore(false).getHasDragged(false) then
                            u15 = u15 + v11

                            if u15 >= 1.5 then
                                u17 = true
                                setShowHint(true)
                            end
                        end

                        if u21 and u14 >= 0.14 then
                            u21 = false
                            u40.current = true
                            v13 = u74(v7, v6, character)
                            u52.current = v13

                            u18(v13)
                            u23(true)

                            local current_5 = u60.current

                            if not u44.current and #v13 > 0 then
                                u44.current = true

                                if current_5 then
                                    current_5(v13)
                                end
                            end
                        end
                    end
                )

                return function() -- Line: 368; upvalues: runService (upval), u33 (val), u18_2 (ref)
                    runService:UnbindFromRenderStep(u33)

                    if u18_2 then
                        u18_2:Destroy()
                    end
                end
            end

            return nil
        end,
        v4
    )

    return {
        placements = v1,
        areCalloutsShown = v2,
        pinStates = u27,
        revealedRef = u40,
        placementsRef = u52,
    }
end