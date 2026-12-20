-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CredentialsProtocol.CredentialsProtocol.CredentialsProtocolErrorCodes
-- Decompile time: 0.27 ms

return {
    UNMAPPED_ERROR_CODE = "UNMAPPED_ERROR_CODE: [%s]",
    GetCredentialsErrorCodes = {
        [0] = "UNKNOWN",
        "CANCELLATION_ERROR",
        "INTERRUPTED_ERROR",
        "INVALID_REQUEST",
        "JSON_EXCEPTION",
        "CREDENTIALS_PROTOCOL_NOT_SUPPORTED",
        "NO_CREDENTIALS_FOUND",
        "CREDENTIAL_UNSUPPORTED",
        [11] = "INVALID_STATE_ERROR",
    },
    RegisterCredentialsErrorCodes = {
        PASSWORD_SAVE_FAILED = "PasswordSaveFailed",
        PASSWORD_AUTOFILL_DISABLED = "PasswordAutoFillDisabled",
        INVALID_PARAMETERS = "InvalidParameters",
    },
}