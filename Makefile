ifndef config
  config=release
endif
export config

QMAKE_DIR=$(realpath ./Ports/Quake2/Premake/Build-Linux/gmake)

PROJECTS := quake2-game quake2-gles2

.PHONY: all clean $(PROJECTS)

all: $(PROJECTS)

quake2-game quake2-gles2:
	${MAKE} -C $(QMAKE_DIR) $@

clean:
	${MAKE} -C $(QMAKE_DIR) clean

