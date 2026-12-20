-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CallProtocol.CallProtocol.Enums.CallStatus
-- Decompile time: 0.43 ms

return require((script:FindFirstAncestor("CallProtocol")).Parent.enumerate)(
    script.Name,
    {
        Idle = "Idle",
        Ringing = "Ringing",
        Accepting = "Accepting",
        Initializing = "Initializing",
        Connecting = "Connecting",
        Active = "Active",
    }
)