add_rules("plugin.compile_commands.autoupdate", { outputdir = ".", lsp = "clangd" })

set_config("builddir", "out")

set_project("sdl-template")
set_version("1.0.0")
set_languages("c++17")

package("sdl3")
    set_urls("https://github.com/libsdl-org/SDL.git")
    add_versions("3.4.2", "release-3.4.2")
    on_install(function (package)
        import("package.tools.cmake").install(package)
    end)
package_end()

add_requires("sdl3 release-3.4.2", { configs = {shared = true}})

target("sdl-template")
    set_kind("binary")
    add_files("main.cpp", "src/*.cpp")
    add_includedirs("include")
    add_packages("sdl3")
