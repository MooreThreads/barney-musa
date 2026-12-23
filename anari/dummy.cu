// SPDX-FileCopyrightText: Copyright (c) 2025 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
// SPDX-License-Identifier: Apache-2.0


/*! \file anari/dummy.cpp - Intentionally empty CUDA file whose only
    purpose is to 'force' cmake to link in CUDA runtime to the
    generated library (it is likely a cmake bug that this is even
    required, but it works for us, so this is what we do) */
#include <stdio.h>
#include <stdlib.h>

#if defined(__CUDACC__) || defined(__MUSACC__)
# define BARNEY_DUMMY_GLOBAL __global__
#else
/* Host-only compilation is used for the API/linker glue.  Keep the symbol
   available there without pretending to execute a GPU kernel on the CPU. */
# define BARNEY_DUMMY_GLOBAL
#endif

BARNEY_DUMMY_GLOBAL void dummyKernel()
{
  /* nothing */
}

extern "C" void dummy_anari()
{
#if defined(__CUDACC__) || defined(__MUSACC__)
  dummyKernel<<<32, 32>>>();
#endif
}
