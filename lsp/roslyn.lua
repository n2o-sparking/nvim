return {
    settings = {
        ["csharp|background_analysis"] = {
            dotnet_analyzer_diagnostics_scope = "openFiles",
            dotnet_compiler_diagnostics_scope = "openFiles",
        },
        ["csharp|code_lens"] = {
            dotnet_enable_reference_code_lens = "openFiles",
            dotnet_enable_tests_code_lens  = "openFiles",
        },
    }
}
