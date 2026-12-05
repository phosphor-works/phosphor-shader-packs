# SPDX-FileCopyrightText: 2026 Phosphor Works Team
# SPDX-License-Identifier: LGPL-2.1-or-later
#
# What the checks of this repository build from another repository: the
# phosphor-engine-libs commit whose phosphor-pack-validate the Validate job of
# CI runs over every pack. Pinned to its archive by version, URL and SHA-256.
# Nothing that installs the packs reads this file.
#
# Bumping the pin: change its VERSION, URL, FILE and SHA256 together, with the
# hash taken from a download you checked.

# Every pin here is for the checks only. workspace/tools/sync reads this list,
# so that it does not hold an app's phosphor-engine-libs pin to this one.
set(PHOSPHOR_SHADER_PACKS_TEST_DEPS phosphor-engine-libs)

set(PHOSPHOR_SHADER_PACKS_DEP_phosphor-engine-libs_VERSION "4ec99604179f9c31417289bcac296de5ff81a3b5")
set(PHOSPHOR_SHADER_PACKS_DEP_phosphor-engine-libs_URL "https://github.com/phosphor-works/phosphor-engine-libs/archive/4ec99604179f9c31417289bcac296de5ff81a3b5.tar.gz")
set(PHOSPHOR_SHADER_PACKS_DEP_phosphor-engine-libs_FILE "phosphor-engine-libs-4ec99604179f9c31417289bcac296de5ff81a3b5.tar.gz")
set(PHOSPHOR_SHADER_PACKS_DEP_phosphor-engine-libs_SHA256 "1e57af318416f8150e012c09e18528a577fbf15d247447324c730bc8f4adf44a")
