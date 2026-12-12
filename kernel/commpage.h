// SPDX-License-Identifier: GPL-3.0-or-later

#pragma once
#include <cstdint>

namespace idroid::commpage {
// Maps and fills both commpages. Call after vm::reserve_all().
void install();
// mach_timebase_info: ticks * numer / denom = nanoseconds.
inline constexpr uint64_t kTimebaseNumer = 125, kTimebaseDenom = 3;
inline constexpr uint64_t kFrequency = 24000000;
uint64_t frequency();
uint64_t absolute_time();
// The host counter's (CNTVCT_EL0's) rate in Hz: measured, or CNTFRQ_EL0 where that agrees with
// the measurement. Read once as the program starts, so a signal handler may call it.
uint64_t host_rate();
}  // namespace idroid::commpage
