-- Script path: game:GetService("CorePackages").Packages._Index.RoactAppExperiment.RoactAppExperiment.MockIXPService
-- Decompile time: 2.60 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2, a3, a4, a5) -- Line: 4; upvalues: u0 (val); types: a5: number?
    local v1 = {_browserTrackerLoadingStatus = Enum.IXPLoadingStatus.Initialized}
    v1._userLoadingStatus = a3 and Enum.IXPLoadingStatus.Initialized
        or Enum.IXPLoadingStatus.None
    v1._userId = a5 or 0
    v1._browserTrackerLayerData = a1
    v1._userLayerData = a2
    v1._initializeDelay = a4 or 0.1
    v1._exposureEventsFired = {}
    v1._browserTrackerBindableEvent = Instance.new("BindableEvent")
    v1.OnBrowserTrackerLayerLoadingStatusChanged = v1._browserTrackerBindableEvent.Event
    v1._userBindableEvent = Instance.new("BindableEvent")
    v1.OnUserLayerLoadingStatusChanged = v1._userBindableEvent.Event

    setmetatable(v1, u0)

    return v1
end

function u0._SetBrowserTrackerIXPLoadingStatus(a1, a2) -- Line: 32
    if a1._browserTrackerLoadingStatus ~= a2 then
        a1._browserTrackerLoadingStatus = a2
        a1._browserTrackerBindableEvent:Fire(a2)
    end
end

function u0:_SetUserIXPLoadingStatus(a2, a3) -- Line: 39
    if self._userLoadingStatus ~= a2 or self._userId ~= a3 then
        self._userLoadingStatus = a2
        self._userId = a3

        self._userBindableEvent:Fire(self._userLoadingStatus, self._userId)
    end
end

function u0.RegisterUserLayers(a1, a2) -- Line: 47
end

function u0.InitializeUserLayers(a1, a2) -- Line: 49
    if a1._userLoadingStatus ~= Enum.IXPLoadingStatus.Initialized
        or a1._userId ~= 0 and a2 ~= a1._userId then
        a1:_SetUserIXPLoadingStatus(Enum.IXPLoadingStatus.Pending, a2)

        spawn(function() -- Line: 56; upvalues: a1 (val), a2 (val)
            wait(a1._initializeDelay)
            a1:_SetUserIXPLoadingStatus(Enum.IXPLoadingStatus.Initialized, a2)
        end)
    end
end

function u0.GetBrowserTrackerLayerVariables(a1, a2) -- Line: 63
    if a1._browserTrackerLoadingStatus == Enum.IXPLoadingStatus.Initialized then
        return a1._browserTrackerLayerData[a2]
    end

    return {}
end

function u0.GetUserLayerVariables(a1, a2) -- Line: 70
    if a1._userLoadingStatus == Enum.IXPLoadingStatus.Initialized then
        return a1._userLayerData[a2]
    end

    return {}
end

function u0.ClearUserLayers(a1) -- Line: 77
    a1._userLoadingStatus = Enum.IXPLoadingStatus.None
    a1._userId = 0

    a1._userBindableEvent:Fire(a1._userLoadingStatus, a1._userId)
end

function u0.GetBrowserTrackerLayerLoadingStatus(a1) -- Line: 83
    return a1._browserTrackerLoadingStatus
end

function u0.GetUserLayerLoadingStatus(a1) -- Line: 87
    return a1._userLoadingStatus
end

function u0.GetBrowserTrackerStatusForLayer(a1, a2) -- Line: 91
    return a1._browserTrackerLoadingStatus
end

function u0.GetUserStatusForLayer(a1, a2) -- Line: 95
    return a1._userLoadingStatus
end

function u0.LogUserLayerExposure(a1, a2) -- Line: 99
    table.insert(a1._exposureEventsFired, a2)
end

function u0.LogBrowserTrackerLayerExposure(a1, a2) -- Line: 103
    table.insert(a1._exposureEventsFired, a2)
end

return u0