-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimNumericalDataValid.CurveAnimNumericalDataValid
-- Decompile time: 6.26 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local GetFStringUGCValidationMaxAnimationLength = require(Parent.flags.GetFStringUGCValidationMaxAnimationLength)
local GetFStringUGCValidateFrameDeltaKeyTimeTol = require(Parent.flags.GetFStringUGCValidateFrameDeltaKeyTimeTol)
local getFIntUGCValidateMaxAnimationFPS = require(Parent.flags.getFIntUGCValidateMaxAnimationFPS)
local getFIntUGCValidateMaxMarkerCurveValueLength = require(Parent.flags.getFIntUGCValidateMaxMarkerCurveValueLength)
local getFIntUGCValidateMaxTotalInternalMarkers = require(Parent.flags.getFIntUGCValidateMaxTotalInternalMarkers)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
}

local function areNumbersGood(...) -- Line: 22
    local v1

    local function isNaN(a1) -- Line: 23; types: a1: number
        return a1 ~= a1
    end

    local function isInfinite(a1) -- Line: 27; types: a1: number
        local v1 = true

        if a1 ~= (1 / 0) then
            v1 = a1 == (-1 / 0)
        end

        return v1
    end

    local v2 = {...}
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        if j ~= j then
            return false
        end

        v1 = true

        if j ~= (1 / 0) then
            v1 = j == (-1 / 0)
        end

        if v1 then
            return false
        end
    end

    return true
end

function v1.run(a1, a2)
    -- Line: 42
    -- upvalues: getFIntUGCValidateMaxAnimationFPS (val), GetFStringUGCValidateFrameDeltaKeyTimeTol (val)
    -- upvalues: GetFStringUGCValidationMaxAnimationLength (val), getFIntUGCValidateMaxTotalInternalMarkers (val)
    -- upvalues: ErrorSourceStrings (val), areNumbersGood (val), getFIntUGCValidateMaxMarkerCurveValueLength (val)
    local Keys_3, Markers, Time, v1, v2, v3, v4
    local v5 = 1 / getFIntUGCValidateMaxAnimationFPS()
        * GetFStringUGCValidateFrameDeltaKeyTimeTol.asNumber()
    local v6 = math.ceil(1 / v5 * (GetFStringUGCValidationMaxAnimationLength.asNumber()))
    local v7 = nil
    local v8 = nil
    local v9 = a1

    for i, j in a2.curveAnimations, v7, v8 do
        for k, n in j:GetDescendants() do
            if n:IsA("MarkerCurve") then
                Markers = n:GetMarkers()
                v1 = math.min(getFIntUGCValidateMaxTotalInternalMarkers(), v6)

                if v1 < #Markers then
                    v9:fail(
                        ErrorSourceStrings.Keys.CurveAnim_TooManyMarkers,
                        {count = tostring(#Markers), maxAllowed = tostring(v1)}
                    )
                    return
                end

                for i6, i7 in Markers do
                    if i7.Time and areNumbersGood(i7.Time) and i7.Value then
                        v4 = #i7.Value

                        if not (getFIntUGCValidateMaxMarkerCurveValueLength() < v4) then
                            continue
                        end
                    end

                    v9:fail(ErrorSourceStrings.Keys.CurveAnim_InvalidMarkerData)

                    return
                end
            elseif n:IsA("FloatCurve") then
                Keys_3 = n:GetKeys()

                if v6 < #Keys_3 then
                    v9:fail(
                        ErrorSourceStrings.Keys.CurveAnim_TooManyKeys,
                        {maxAllowed = tostring(v6)}
                    )
                    return
                end

                Time = nil
                v2 = nil
                v3 = nil

                for m, i5 in Keys_3, v2, v3 do
                    if i5.Time
                        and areNumbersGood(i5.Time)
                        and i5.Value
                        and areNumbersGood(i5.Value) then
                        if not Time then
                            if not (i5.Time < 0) then
                                Time = i5.Time
                                continue
                            end

                            v9:fail(
                                ErrorSourceStrings.Keys.CurveAnim_NegativeKeyTime,
                                {
                                    curvePath = ("%*.%*.%*"):format(if not n.Parent.Parent then "-" else n.Parent.Parent.Name, n.Parent.Name, n.Name),
                                }
                            )

                            return
                        end

                        v4 = Time + v5

                        if not (i5.Time < v4) then
                            Time = i5.Time
                            continue
                        end

                        v9:fail(
                            ErrorSourceStrings.Keys.CurveAnim_KeysTooClose,
                            {
                                curvePath = ("%*.%*.%*"):format(if not n.Parent.Parent then "-" else n.Parent.Parent.Name, n.Parent.Name, n.Name),
                                maxFPS = tostring((getFIntUGCValidateMaxAnimationFPS())),
                            }
                        )

                        return
                    end

                    v9:fail(ErrorSourceStrings.Keys.CurveAnim_InvalidCurveData)

                    return
                end
            end
        end
    end
end

return v1