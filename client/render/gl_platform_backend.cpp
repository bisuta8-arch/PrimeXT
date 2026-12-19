/*
gl_platform_backend.cpp - platform-specific renderer backend validation
Copyright (C) 2026 bisuta8-arch

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.
*/

#include <string.h>
#include "gl_local.h"
#include "gl_platform_backend.h"

bool GL_PlatformBackend_Init(void)
{
#if defined(PRIMEXT_BACKEND_GLES1_NANOGL)
	// PrimeXT's Android path currently relies on the engine's NanoGL
	// compatibility layer. A native GLES2 context is not interchangeable:
	// this renderer still uses the fixed-function OpenGL 1.x entry points.
	const char *version = glConfig.version_string ? glConfig.version_string : "";
	const char *renderer = glConfig.renderer_string ? glConfig.renderer_string : "";

	if (!strstr(version, "OpenGL ES") && !strstr(renderer, "NanoGL"))
	{
		gEngfuncs.Con_Printf( "PrimeXT: Android GLES1/NanoGL backend requires an OpenGL ES context or NanoGL renderer (got '%s', '%s')\n",
			version, renderer);
		return false;
	}

	gEngfuncs.Con_Printf( "PrimeXT: Android GLES1/NanoGL compatibility backend selected (%s)\n",
		version[0] ? version : renderer);
	return true;
#elif defined(PRIMEXT_BACKEND_OPENGL)
	gEngfuncs.Con_Printf( "PrimeXT: desktop OpenGL backend selected (%s)\n",
		glConfig.version_string ? glConfig.version_string : "unknown GL version");
	return true;
#else
	gEngfuncs.Con_Printf( "PrimeXT: no renderer backend was selected at build time\n");
	return false;
#endif
}
