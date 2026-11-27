#  Copyright (c) Meta Platforms, Inc. and affiliates.
#  This source code is licensed under both the GPLv2 (found in the
#  COPYING file in the root directory) and Apache 2.0 License
#  (found in the LICENSE.Apache file in the root directory).

# - Find zxc
# Find the zxc compression library and includes
#
# ZXC_INCLUDE_DIRS - where to find zxc.h, etc.
# ZXC_LIBRARIES - List of libraries when using zxc.
# ZXC_FOUND - True if zxc found.

find_path(ZXC_INCLUDE_DIRS
  NAMES zxc.h
  HINTS ${zxc_ROOT_DIR}/include)

find_library(ZXC_LIBRARIES
  NAMES zxc
  HINTS ${zxc_ROOT_DIR}/lib)

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(zxc DEFAULT_MSG ZXC_LIBRARIES ZXC_INCLUDE_DIRS)

mark_as_advanced(
  ZXC_LIBRARIES
  ZXC_INCLUDE_DIRS)

if(ZXC_FOUND AND NOT (TARGET zxc::zxc))
  add_library (zxc::zxc UNKNOWN IMPORTED)
  set_target_properties(zxc::zxc
    PROPERTIES
      IMPORTED_LOCATION ${ZXC_LIBRARIES}
      INTERFACE_INCLUDE_DIRECTORIES ${ZXC_INCLUDE_DIRS})
endif()
