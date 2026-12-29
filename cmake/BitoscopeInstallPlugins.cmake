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

function(bitoscope_install_plugins output_dir destination)
  if(ARGN)
    install(TARGETS ${ARGN} RUNTIME DESTINATION ${destination})
    if(WIN32)
      install(DIRECTORY "${output_dir}/" DESTINATION ${destination} FILES_MATCHING PATTERN "*.dll")
    endif()
  endif()
endfunction()
