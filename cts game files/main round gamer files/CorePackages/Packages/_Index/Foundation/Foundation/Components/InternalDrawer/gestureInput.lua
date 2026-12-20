-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.gestureInput
-- Decompile time: 6.92 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Connection = require(Foundation.Utility.Wrappers.Connection)
local DragIntent = require(Foundation.Enums.DragIntent)
local Services = require(Foundation.Utility.Wrappers.Services)
local Signal = require(Foundation.Utility.Wrappers.Signal)
local swipeMath = require(script.Parent.swipeMath)
local UserInputService = Services.UserInputService

local function isPointerDown(a1) -- Line: 43; types: a1: userdata
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
        v1 = a1.UserInputType == Enum.UserInputType.Touch
    end

    return v1
end

local function isOwnHit(a1, a2, a3) -- Line: 127; types: a1: userdata, a2: userdata, a3: userdata?
    if a2 ~= a1 and not a2:IsDescendantOf(a1) then
        local v1 = false

        if a3 ~= nil then
            v1 = true

            if a2 ~= a3 then
                v1 = a2:IsDescendantOf(a3)
            end
        end

        return v1
    end

    return true
end

return {
    beginGesture = function(a1, a2) -- Line: 65; upvalues: DragIntent (val); types: a1: userdata, a2: number
        return {
            velocityX = 0,
            input = a1,
            startX = a1.Position.X,
            startY = a1.Position.Y,
            lastX = a1.Position.X,
            lastTime = a2,
            intent = DragIntent.Pending,
        }
    end,
    canBegin = function(a1, a2) -- Line: 61; upvalues: UserInputService (val); types: a1: table?, a2: userdata
        local v1 = false

        if a1 == nil then
            v1 = true

            if a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = a2.UserInputType == Enum.UserInputType.Touch
            end

            if v1 then
                v1 = UserInputService:GetFocusedTextBox() == nil
            end
        end

        return v1
    end,
    connectPointer = function(a1) -- Line: 161; upvalues: Connection (val), Signal (val), UserInputService (val); types: a1: table
        local u1 = nil

        local function stopTracking() -- Line: 164; upvalues: u1 (ref), Connection (upval)
            if u1 ~= nil then
                Connection.Disconnect(u1)

                u1 = nil
            end
        end

        local u8 = Signal.Connect(
            UserInputService.InputBegan,
            function(a1_2)
                -- Line: 171
                -- upvalues: a1 (val), u1 (ref), Signal (upval), UserInputService (upval)
                -- types: a1_2: userdata
                if a1.onBegan(a1_2) and u1 == nil then
                    u1 = Signal.Connect(UserInputService.InputChanged, a1.onChanged)
                end
            end
        )
        local u14 = Signal.Connect(
            UserInputService.InputEnded,
            function(a1_2) -- Line: 176; upvalues: a1 (val), u1 (ref), Connection (upval); types: a1_2: userdata
                if a1.onEnded(a1_2) and u1 ~= nil then
                    Connection.Disconnect(u1)

                    u1 = nil
                end
            end
        )

        return function() -- Line: 182; upvalues: Connection (upval), u8 (val), u14 (val), u1 (ref)
            Connection.Disconnect(u8)
            Connection.Disconnect(u14)

            if u1 ~= nil then
                Connection.Disconnect(u1)

                u1 = nil
            end
        end
    end,
    isForeignHit = function(a1, a2, a3) -- Line: 152; types: a1: userdata, a2: userdata?, a3: userdata?
        local v1

        if a2 == nil then
            return false
        end

        if a2 == a1 then
            v1 = true
        elseif not a2:IsDescendantOf(a1) then
            v1 = false

            if a3 ~= nil then
                v1 = true

                if a2 ~= a3 then
                    v1 = a2:IsDescendantOf(a3)
                end
            end
        else
            v1 = true
        end

        return not v1
    end,
    isInside = function(a1, a2) -- Line: 34; types: a1: userdata, a2: vector
        local AbsolutePosition = a1.AbsolutePosition
        local AbsoluteSize = a1.AbsoluteSize
        local v1 = false

        if AbsolutePosition.X <= a2.X then
            v1 = false

            if AbsolutePosition.Y <= a2.Y then
                v1 = false

                if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
                    v1 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                end
            end
        end

        return v1
    end,
    matchesMove = function(a1, a2) -- Line: 47; types: a1: userdata, a2: userdata
        if a2.UserInputType == Enum.UserInputType.Touch then
            return a1 == a2
        end

        return a1.UserInputType == Enum.UserInputType.MouseMovement
    end,
    matchesRelease = function(a1, a2) -- Line: 54; types: a1: userdata, a2: userdata
        if a2.UserInputType == Enum.UserInputType.Touch then
            return a1 == a2
        end

        return a1.UserInputType == Enum.UserInputType.MouseButton1
    end,
    move = function(a1, a2, a3)
        -- Line: 106
        -- upvalues: DragIntent (val), swipeMath (val)
        -- types: a1: table, a2: userdata, a3: number?
        local v1, v2
        local Position = a2.Position
        local X = Position.X
        local v3 = X - a1.startX
        local v4 = Position.Y - a1.startY

        if a1.intent == DragIntent.Pending then
            v2 = swipeMath.classifyDrag(v3, v4, 8, a3)

            if v2 ~= DragIntent.Claim then
                if v2 == DragIntent.Ignore then
                    a1.intent = DragIntent.Ignore
                end

                v1 = false
            else
                a1.intent = DragIntent.Claim
                v1 = true
            end
        else
            v1 = false
        end

        if a1.intent == DragIntent.Claim then
            local v5 = os.clock()
            local v6 = v5 - a1.lastTime

            if v6 > 0 then
                a1.velocityX = (X - a1.lastX) / v6
            end

            a1.lastX = X
            a1.lastTime = v5
        end

        return v1, v2, X
    end,
    sampleVelocity = function(a1, a2, a3) -- Line: 95; types: a1: table, a2: number, a3: number
        local v1 = a3 - a1.lastTime

        if v1 > 0 then
            a1.velocityX = (a2 - a1.lastX) / v1
        end

        a1.lastX = a2
        a1.lastTime = a3
    end,
    setProgressIfChanged = function(a1, a2, a3) -- Line: 119; types: a1: table, a2: function, a3: number
        if a1.lastProgress == a3 then
            return
        end

        a1.lastProgress = a3
        a2(a3)
    end,
    topGuiAt = function(a1, a2, a3) -- Line: 136; types: a1: userdata, a2: vector, a3: userdata?
        local v1
        local v2 = a1:FindFirstAncestorWhichIsA("PlayerGui")

        if v2 == nil then
            v2 = a1:FindFirstAncestorWhichIsA("CoreGui")
        end

        if v2 == nil then
            return nil
        end

        local X = a2.X
        local Y = a2.Y
        local v3, v4 = a1, a3

        for i, j in v2:GetGuiObjectsAtPosition(X, Y) do
            if typeof(j) == "Instance" and j:IsA("GuiObject") then
                if not j.Active then
                    if j == v3 then
                        v1 = true
                    elseif not j:IsDescendantOf(v3) then
                        v1 = false

                        if v4 ~= nil then
                            v1 = true

                            if j ~= v4 then
                                v1 = j:IsDescendantOf(v4)
                            end
                        end
                    else
                        v1 = true
                    end

                    if not v1 then
                        continue
                    end
                end

                return j
            end
        end

        return nil
    end,
    updateClaim = function(a1, a2, a3, a4)
        -- Line: 79
        -- upvalues: DragIntent (val), swipeMath (val)
        -- types: a1: table, a2: number, a3: number, a4: number?
        if a1.intent ~= DragIntent.Pending then
            return false
        end

        local v1 = swipeMath.classifyDrag(a2, a3, 8, a4)

        if v1 == DragIntent.Claim then
            a1.intent = DragIntent.Claim
            return true
        end

        if v1 == DragIntent.Ignore then
            a1.intent = DragIntent.Ignore
        end

        return false
    end,
}