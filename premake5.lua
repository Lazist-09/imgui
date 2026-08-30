project "ImGui"
    kind "StaticLib"
    language "C++"
    cppdialect "C++17"
    staticruntime "off"   -- 和其他项目保持一致，使用 /MDd /MD

    targetdir ("bin/" .. outputdir .. "/%{prj.name}")
    objdir ("bin-int/" .. outputdir .. "/%{prj.name}")

    files
    {
        "imconfig.h",
        "imgui.h",
        "imgui_internal.h",
        "imstb_rectpack.h",
        "imstb_textedit.h",
        "imstb_truetype.h",

        "imgui.cpp",
        "imgui_draw.cpp",
        "imgui_widgets.cpp",
        "imgui_tables.cpp",     -- v1.80+ 才有，如果你版本旧可以删掉
        "imgui_demo.cpp",

        -- 官方后端文件
        "backends/imgui_impl_glfw.cpp",
        "backends/imgui_impl_opengl3.cpp",
    }

    includedirs
    {
        ".",-- ImGui 根目录（找 imgui.h）
        "../GLFW/include",                       -- imgui_impl_glfw.cpp 需要 <GLFW/glfw3.h>
        "../Glad/include",                       -- imgui_impl_opengl3.cpp 需要 <glad/glad.h>
    }

    filter "system:windows"
        systemversion "latest"

    filter "configurations:Debug"
        runtime "Debug"
        symbols "on"

    filter "configurations:Release"
        runtime "Release"
        optimize "on"

    filter "configurations:Dist"
        runtime "Release"
        optimize "on"
