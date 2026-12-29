# SPDX-License-Identifier: GPL-3.0-or-later
#
# Copyright (C) 2026 megabyte1024
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <http://www.gnu.org/licenses/>.

set(BITOSCOPE_UTF8_CODE_PAGE_MANIFEST "${CMAKE_CURRENT_LIST_DIR}/utf8_code_page.manifest")

function(bitoscope_use_utf8_in_own_programs dir)
  if(NOT MSVC)
    return()
  endif()
  get_property(subdirs DIRECTORY "${dir}" PROPERTY SUBDIRECTORIES)
  foreach(subdir IN LISTS subdirs)
    bitoscope_use_utf8_in_own_programs("${subdir}")
  endforeach()
  get_property(targets DIRECTORY "${dir}" PROPERTY BUILDSYSTEM_TARGETS)
  foreach(target IN LISTS targets)
    get_target_property(type ${target} TYPE)
    get_target_property(source_dir ${target} SOURCE_DIR)
    bitoscope_is_own_source("${source_dir}/" own)
    if(type STREQUAL "EXECUTABLE" AND own)
      target_sources(${target} PRIVATE "${BITOSCOPE_UTF8_CODE_PAGE_MANIFEST}")
    endif()
  endforeach()
endfunction()
