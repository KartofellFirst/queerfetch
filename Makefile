SRC = src/fetch.gay
CC ?= cc
CFLAGS = -O2 -std=gnu23 -Wall -Wextra
LDLIBS = -lm
PREFIX ?= /usr/local

ifeq ($(shell uname -s),Darwin)
LDLIBS += -framework CoreFoundation -framework IOKit
endif

all: queerfetch

gay: queerfetch

queerfetch: ${SRC} config/config.queer
	${CC} ${CFLAGS} ${LDFLAGS} -x c ${SRC} -o $@ ${LDLIBS}

clean:
	rm -rf queerfetch queerfetch.dSYM queerfetch-debug queerfetch-debug.dSYM

megay: queerfetch
	mkdir -p ${DESTDIR}${PREFIX}/bin
	cp queerfetch ${DESTDIR}${PREFIX}/bin
	chmod 755 ${DESTDIR}${PREFIX}/bin/queerfetch

uninstall:
	rm -f ${DESTDIR}${PREFIX}/bin/queerfetch

.PHONY: all gay clean megay uninstall
