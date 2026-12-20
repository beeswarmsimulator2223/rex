-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.SpinnableAvatarViewport.useSpinnableAvatarViewportViewModel
-- Decompile time: 32.43 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.EditProfileBackground)

local useLocalization = require(Parent.Localization).Hooks.useLocalization
require(ProfilePlatform.Common.Types)

local InspectAvatarUtils = require(script.Parent.Parent.InspectAvatarUtils)
local ItemDisplayHelpers = require(script.Parent.Parent.ItemDisplayHelpers)
local AvatarSpin = script.Parent.Parent.AvatarSpin
local AvatarSpinPhysics = require(AvatarSpin.AvatarSpinPhysics)
local CalloutItemInfo = require(AvatarSpin.CalloutItemInfo)

require(AvatarSpin.CalloutLayout)

local CalloutScoring = require(AvatarSpin.CalloutScoring)
local ItemAnchors = require(AvatarSpin.ItemAnchors)
local AnchorSurfaceSnap = require(AvatarSpin.AnchorSurfaceSnap)
local GetInspectAvatarSpinIntroStore = require(ProfilePlatform.Stores.GetInspectAvatarSpinIntroStore)
local TapTargets = require(AvatarSpin.TapTargets)

require(script.Parent.SpinnableAvatarViewportView)

local useSpinDragInput = require(script.Parent.useSpinDragInput)
local useSpinRenderLoop = require(script.Parent.useSpinRenderLoop)

require(script.Parent.Types)

local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences
local isItemPurchasable = InspectAvatarUtils.isItemPurchasable
local getEffectivePrice = InspectAvatarUtils.getEffectivePrice
local getStatusKind = CalloutItemInfo.getStatusKind
local getCurrentPriceLine = CalloutItemInfo.getCurrentPriceLine

local function yawFacingCamera(a1) -- Line: 56; types: a1: vector
    return (math.deg((math.atan2(a1.X, -a1.Z))))
end

local u104 = {}

for i, j in ItemDisplayHelpers.PRICE_STATUS_LOCALIZATION_KEYS do
    u104[i] = j
end

return function(a1)
    -- Line: 96
    -- upvalues: RunService (val), UserInputService (val), usePreferences (val), React (val), useTokens (val)
    -- upvalues: useLocalization (val), u104 (val), ItemAnchors (val), AnchorSurfaceSnap (val), getEffectivePrice (val)
    -- upvalues: CalloutScoring (val), getStatusKind (val), AvatarSpinPhysics (val)
    -- upvalues: GetInspectAvatarSpinIntroStore (val), useSpinRenderLoop (val), TapTargets (val), useSpinDragInput (val)
    -- upvalues: getCurrentPriceLine (val), isItemPurchasable (val)
    -- types: a1: table
    local v1
    local serviceOverrides = a1.serviceOverrides
    local runService = if not serviceOverrides then
        RunService
    else
        if not serviceOverrides.runService then RunService else serviceOverrides.runService
    local userInputService = if not serviceOverrides then
        UserInputService
    else
        if not serviceOverrides.userInputService then
            UserInputService
        else
            serviceOverrides.userInputService
    local clock = if not serviceOverrides then
        os.clock
    else
        if not serviceOverrides.clock then os.clock else serviceOverrides.clock
    local playSnapHaptic = if not serviceOverrides then nil else serviceOverrides.playSnapHaptic
    local u28 = React.useRef(usePreferences().reducedMotion == true)
    u28.current = v1
    local u30 = useTokens()
    local u33 = useLocalization({buy = "Feature.Catalog.Action.Buy", rotate = "Feature.Avatar.Action.Rotate"})
    local u36 = useLocalization(u104)
    local u40, u41 = React.useState(nil)
    local v2, v3 = React.useState(false)
    local v4 = React.useRef(false)
    local u54 = React.useRef(nil)
    local u59 = React.useRef(CFrame.new())
    local u63 = React.useRef(nil)
    local u67, u68 = React.useState(nil)
    local u72 = React.useRef(nil)
    u72.current = u67
    local useMemo = React.useMemo
    local v5 = {a1.displayItems}
    local u86 = useMemo(
        function() -- Line: 125; upvalues: a1 (val)
            local v1 = {}

            for i, j in a1.displayItems do
                if j.id then
                    v1[j.id] = j
                end
            end

            return v1
        end,
        v5
    )
    local useMemo_2 = React.useMemo
    local v6 = {a1.displayItems}
    local u92 = useMemo_2(
        function() -- Line: 135; upvalues: a1 (val)
            local v1 = {}

            for i, j in a1.displayItems do
                if j.id then
                    v1[j.id] = i
                end
            end

            return v1
        end,
        v6
    )
    local findAccessory = if not serviceOverrides then nil else serviceOverrides.findAccessory
    local useMemo_3 = React.useMemo
    local v7 = {u40, a1.displayItems, findAccessory}
    local u107 = useMemo_3(
        function()
            -- Line: 146
            -- upvalues: u40 (val), ItemAnchors (upval), a1 (val), findAccessory (val), AnchorSurfaceSnap (upval)
            if not u40 then
                return {}
            end

            return AnchorSurfaceSnap.snap(u40.worldModel, ItemAnchors.resolve(u40.character, a1.displayItems, findAccessory), u40.character:GetPivot(), u40.camera.CFrame.Position)
        end,
        v7
    )
    local v8 = {u86}
    local v9 = React.useMemo(
        function()
            -- Line: 159
            -- upvalues: u86 (val), getEffectivePrice (upval), CalloutScoring (upval), getStatusKind (upval)
            local v1
            local v2 = {}

            for i, j in u86 do
                v2[i] = (getEffectivePrice(j))
            end

            local v3 = CalloutScoring.priceRanks(v2)
            local v4 = {}

            for k, n in u86 do
                v1 = {statusKind = getStatusKind(n), priceRank = v3[k]}
                v4[k] = v1
            end

            return v4
        end,
        v8
    )
    local v10 = {u107}
    v7 = React.useMemo(
        function() -- Line: 172; upvalues: u107 (val), CalloutScoring (upval)
            local v1 = {}

            for i, j in u107 do
                v1[j.itemId] = (CalloutScoring.viewCoverage(j.anchors))
            end

            return v1
        end,
        v10
    )
    local v11 = {u107}
    v8 = React.useMemo(
        function() -- Line: 180; upvalues: u107 (val)
            local v1 = {}

            for i, j in u107 do
                table.insert(v1, j.itemId)
            end

            return v1
        end,
        v11
    )
    local u129 = a1.isClosing == true
    local u134 = React.useRef(u129)
    u134.current = u129
    local userId = a1.userId
    local u140 = React.useRef(userId)
    u140.current = userId
    local u144 = React.useRef(nil)
    local v12 = {userId}
    local u158 = React.useCallback(
        function(a1)
            -- Line: 198
            -- upvalues: u140 (val), userId (val), u144 (val), u59 (val), AvatarSpinPhysics (upval), u28 (val)
            -- upvalues: u134 (val), GetInspectAvatarSpinIntroStore (upval), u54 (val), u41 (val)
            if u140.current == userId and u144.current ~= a1 then
                u144.current = a1
                u59.current = a1.character:GetPivot()
                local v1 = AvatarSpinPhysics.new()

                if not u28.current
                    and not u134.current
                    and not GetInspectAvatarSpinIntroStore(false).getHasPlayedIntro(false) then
                    GetInspectAvatarSpinIntroStore(false).markIntroPlayed()
                    v1:tweenBy(360, 2.4)
                end

                u54.current = v1
                u41(a1)
            end
        end,
        v12
    )
    local scene = a1.scene
    local v13 = {scene, u158}

    React.useEffect(
        function() -- Line: 218; upvalues: scene (val), u158 (val)
            if scene then
                u158(scene)
            end
        end,
        v13
    )

    v13 = {scene, u40}
    React.useEffect(
        function() -- Line: 225; upvalues: scene (val), u40 (val), u59 (val)
            if scene and u40 == scene then
                local character = scene.character
                local current = u59.current

                return function() -- Line: 231; upvalues: character (val), current (val)
                    if character.Parent then
                        character:PivotTo(current)
                    end
                end
            end

            return nil
        end,
        v13
    )

    v13 = {u129}
    React.useEffect(
        function() -- Line: 238; upvalues: u54 (val), u129 (val), u63 (val), AvatarSpinPhysics (upval)
            local current = u54.current

            if u129 and current then
                u63.current = nil
                current:tweenBy(AvatarSpinPhysics.shortestDelta(current.angle, 0), 0.28)
            end
        end,
        v13
    )

    local onCalloutsShown = a1.onCalloutsShown
    local v14 = {onCalloutsShown, u86}
    v13 = useSpinRenderLoop({
        scene = u40,
        physicsRef = u54,
        baseCFrameRef = u59,
        dragRef = u63,
        wasThrownRef = v4,
        isClosingRef = u134,
        focusedId = u67,
        focusedIdRef = u72,
        itemAnchors = u107,
        rankingById = v9,
        coverageById = v7,
        runService = runService,
        snapHapticOverride = playSnapHaptic,
        setShowHint = v3,
        onCalloutsRevealed = React.useCallback(
            function(a1) -- Line: 248; upvalues: onCalloutsShown (val), u86 (val); types: a1: table
                local v1

                if not onCalloutsShown then
                    return
                end

                local v2 = {}

                for i, j in a1 do
                    v1 = u86[j.id]

                    if v1 then
                        table.insert(v2, v1)
                    end
                end

                onCalloutsShown(v2)
            end,
            v14
        ),
    })
    local placements = v13.placements
    local pinStates = v13.pinStates
    local revealedRef = v13.revealedRef
    local placementsRef = v13.placementsRef
    local openItemDetails = a1.openItemDetails
    local onBuyItem = a1.onBuyItem
    local v15 = {u86, u92, openItemDetails}
    local u236 = React.useCallback(
        function(a1, a2)
            -- Line: 287
            -- upvalues: u86 (val), u68 (val), openItemDetails (val), u92 (val)
            -- types: a1: string
            local v1 = u86[a1]

            if not v1 then
                return
            end

            u68(a1)

            local v2 = v1.itemType or "Asset"

            if a2 then
                openItemDetails(a1, v2, u92[a1], a2)
                return
            end

            openItemDetails(a1, v2, u92[a1])
        end,
        v15
    )
    local v16 = {u236}
    local v17 = React.useCallback(
        function(a1) -- Line: 301; upvalues: u236 (val); types: a1: string
            u236(a1, "pin")
        end,
        v16
    )
    local v18 = {u40, u107, u86, u236, pinStates}
    v16 = useSpinDragInput({
        physicsRef = u54,
        dragRef = u63,
        wasThrownRef = v4,
        isClosing = u129,
        userInputService = userInputService,
        clock = clock,
        setFocusedId = u68,
        setShowHint = v3,
        onTap = React.useCallback(
            function(a1)
                -- Line: 305
                -- upvalues: u40 (val), u68 (val), revealedRef (val), placementsRef (val), TapTargets (upval)
                -- upvalues: pinStates (val), u107 (val), u86 (val), u236 (val)
                local layer = a1.layer

                if u40 and layer then
                    local v1 = a1.startPosition - layer.AbsolutePosition
                    local current = if not revealedRef.current then {} else placementsRef.current

                    if TapTargets.isOverPinOrCard(v1, current, pinStates:getValue()) then
                        return
                    end

                    local v2 = TapTargets.findTappedItem(u40, u107, v1, pinStates:getValue())

                    if v2 and u86[v2] then
                        u236(v2)
                        return
                    end

                    u68(nil)

                    return
                end

                u68(nil)
            end,
            v18
        ),
        onSpinStarted = a1.onSpinStarted,
    })
    local v19 = {u107}
    local u274 = React.useCallback(
        function(a1)
            -- Line: 337
            -- upvalues: u54 (val), u107 (val), u72 (val), u68 (val), AvatarSpinPhysics (upval), u28 (val)
            -- types: a1: string
            local current = u54.current
            local v1 = nil
            local v2 = nil
            local v3 = nil

            for i, j in u107, v2, v3 do
                if j.itemId == a1 then
                    v1 = j
                    break
                end
            end

            if v1 and current and u72.current ~= a1 then
                local normal, shortestDelta, v4
                u68(a1)

                v2 = nil
                local v5 = nil
                local v6 = nil

                for k, n in v1.anchors, v5, v6 do
                    if n.normal and 0.85 <= n.weight then
                        shortestDelta = AvatarSpinPhysics.shortestDelta
                        normal = n.normal
                        v4 = shortestDelta(current.angle, (math.deg((math.atan2(normal.X, -normal.Z)))))

                        if v2 == nil or (math.abs(v4)) < math.abs(v2) then
                            v2 = v4
                        end
                    end
                end

                if v2 then
                    v3 = math.abs(v2)

                    if AvatarSpinPhysics.SNAP_TOLERANCE_DEGREES < v3 then
                        current:tweenBy(v2, if not u28.current then math.abs(v2) / 360 * 0.7 + 0.3 else 0.001)
                    end
                end

                return true
            end

            return false
        end,
        v19
    )
    local controllerRef = a1.controllerRef
    local v20 = {controllerRef, u274}

    React.useEffect(
        function() -- Line: 371; upvalues: controllerRef (val), u274 (val)
            if not controllerRef then
                return nil
            end

            controllerRef.current = {focusItem = u274}

            return function() -- Line: 376; upvalues: controllerRef (upval)
                controllerRef.current = nil
            end
        end,
        v20
    )

    v20 = {placements, u129, u67, u86, u30, u36, u33, onBuyItem, u236}
    v19 = React.useMemo(
        function()
            -- Line: 382
            -- upvalues: u129 (val), placements (val), u86 (val), getCurrentPriceLine (upval), u30 (val), u36 (val)
            -- upvalues: isItemPurchasable (upval), u33 (val), onBuyItem (val), u236 (val), u67 (val)
            local v1
            local v2 = {}

            if u129 then
                return v2
            end

            local v3 = nil
            local v4 = nil

            for i, j in placements, v3, v4 do
                v1 = u86[j.id]

                if v1 then
                    local id = j.id
                    table.insert(
                        v2,
                        {
                            id = id,
                            name = v1.name or "",
                            priceLineContent = getCurrentPriceLine(v1, u30, u36),
                            buyText = if not isItemPurchasable(v1) then nil else u33.buy,
                            onBuy = function() -- Line: 398; upvalues: onBuyItem (upval), id (val)
                                onBuyItem(id)
                            end,
                            onActivated = function() -- Line: 401; upvalues: u236 (upval), id (val)
                                u236(id, "callout")
                            end,
                            isFocused = id == u67,
                            position = Vector2.new(j.x, j.y),
                            size = Vector2.new(j.width, j.height),
                            attachPoint = Vector2.new(j.attachX, j.attachY),
                        }
                    )
                end
            end

            return v2
        end,
        v20
    )
    local v21 = {
        showScene = scene == nil,
        height = a1.height,
        userId = a1.userId,
        userThumbnail = a1.userThumbnail,
        onSceneReady = u158,
        onInputBegan = v16.onInputBegan,
        pinItemIds = v8,
        pinStates = pinStates,
        pinColor = u30.Color.Extended.White.White_100.Color3,
        pinRingColor = u30.Color.OverMedia.OverMedia_0.Color3,
        focusColor = u30.Color.ActionEmphasis.Background.Color3,
        onPinActivated = v17,
        callouts = v19,
    }
    local areCalloutsShown = v13.areCalloutsShown and not u129
    v21.areCalloutsShown = areCalloutsShown
    v21.reduceMotion = v1
    v21.showHint = v2 and not u129
    v21.hintText = u33.rotate

    return v21
end