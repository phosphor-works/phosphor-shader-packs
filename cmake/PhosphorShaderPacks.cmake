# SPDX-FileCopyrightText: 2026 Phosphor Works Team
# SPDX-License-Identifier: LGPL-2.1-or-later

# Included by an application that draws the Phosphor shader packs, after it
# has fetched this repository (at a pinned commit, with CPM):
#
#   include(${phosphor-shader-packs_SOURCE_DIR}/cmake/PhosphorShaderPacks.cmake)
#
# It sets, for each family, the folder in this tree (for tests and validators
# that read the packs unbuilt) and where the family installs, relative to an
# XDG data directory:
#
#   family     folder variable               data subdir variable
#   surface    PHOSPHOR_SURFACE_PACKS_DIR    PHOSPHOR_SURFACE_PACKS_DATA_SUBDIR    phosphor-works/shaders/surface
#   animation  PHOSPHOR_ANIMATION_PACKS_DIR  PHOSPHOR_ANIMATION_PACKS_DATA_SUBDIR  phosphor-works/shaders/animations
#   overlay    PHOSPHOR_OVERLAY_PACKS_DIR    PHOSPHOR_OVERLAY_PACKS_DATA_SUBDIR    phosphor-works/shaders/overlays
#   pointer    PHOSPHOR_POINTER_PACKS_DIR    PHOSPHOR_POINTER_PACKS_DATA_SUBDIR    phosphor-works/shaders/pointer
#   curves     PHOSPHOR_CURVES_DIR           PHOSPHOR_CURVES_DATA_SUBDIR           phosphor-works/curves
#
# An application looks for each family under every XDG data directory, the
# user's own included, and passes the directories it finds to the libraries.
# PHOSPHOR_SHADER_PACKS_FAMILIES lists the families.
#
# It also provides:
#
#   phosphor_install_shader_packs([FAMILY...])
#
# which installs the families named (every family when none is named) to
# ${KDE_INSTALL_DATADIR}, else ${CMAKE_INSTALL_DATADIR}, else share, under each
# family's data subdir. A distribution that packages this repository on its
# own skips the call.

set(PHOSPHOR_SHADER_PACKS_FAMILIES surface animation overlay pointer curves)

get_filename_component(_phosphor_shader_packs_root "${CMAKE_CURRENT_LIST_DIR}/.." ABSOLUTE)
set(PHOSPHOR_SURFACE_PACKS_DIR "${_phosphor_shader_packs_root}/packs/surface")
set(PHOSPHOR_ANIMATION_PACKS_DIR "${_phosphor_shader_packs_root}/packs/animation")
set(PHOSPHOR_OVERLAY_PACKS_DIR "${_phosphor_shader_packs_root}/packs/overlay")
set(PHOSPHOR_POINTER_PACKS_DIR "${_phosphor_shader_packs_root}/packs/pointer")
set(PHOSPHOR_CURVES_DIR "${_phosphor_shader_packs_root}/curves")
unset(_phosphor_shader_packs_root)

set(PHOSPHOR_SURFACE_PACKS_DATA_SUBDIR "phosphor-works/shaders/surface")
set(PHOSPHOR_ANIMATION_PACKS_DATA_SUBDIR "phosphor-works/shaders/animations")
set(PHOSPHOR_OVERLAY_PACKS_DATA_SUBDIR "phosphor-works/shaders/overlays")
set(PHOSPHOR_POINTER_PACKS_DATA_SUBDIR "phosphor-works/shaders/pointer")
set(PHOSPHOR_CURVES_DATA_SUBDIR "phosphor-works/curves")

function(phosphor_install_shader_packs)
    set(families ${ARGN})
    if(NOT families)
        set(families ${PHOSPHOR_SHADER_PACKS_FAMILIES})
    endif()
    if(DEFINED KDE_INSTALL_DATADIR)
        set(dataDir "${KDE_INSTALL_DATADIR}")
    elseif(DEFINED CMAKE_INSTALL_DATADIR)
        set(dataDir "${CMAKE_INSTALL_DATADIR}")
    else()
        set(dataDir "share")
    endif()
    foreach(family IN LISTS families)
        if(NOT family IN_LIST PHOSPHOR_SHADER_PACKS_FAMILIES)
            message(FATAL_ERROR "phosphor_install_shader_packs: unknown family ${family}, "
                                "expected one of ${PHOSPHOR_SHADER_PACKS_FAMILIES}")
        endif()
        if(family STREQUAL "curves")
            install(DIRECTORY "${PHOSPHOR_CURVES_DIR}/"
                    DESTINATION "${dataDir}/${PHOSPHOR_CURVES_DATA_SUBDIR}"
                    FILES_MATCHING PATTERN "*.json")
            continue()
        endif()
        string(TOUPPER "${family}" upper)
        # The whole pack tree, so that every asset a pack's metadata names
        # travels with it. Hidden files and the editor preamble that
        # plasmazones-shader-validate --emit-preamble writes stay out.
        install(DIRECTORY "${PHOSPHOR_${upper}_PACKS_DIR}/"
                DESTINATION "${dataDir}/${PHOSPHOR_${upper}_PACKS_DATA_SUBDIR}"
                PATTERN ".*" EXCLUDE
                PATTERN "p_generated.glsl" EXCLUDE)
    endforeach()
endfunction()
